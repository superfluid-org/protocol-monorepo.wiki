# Yield Backend — Admin Manual

This document is intended for **SuperToken admins** who enable, configure, or operate a yield backend on a SuperToken. It describes what a yield backend is, its eligibility rules, and the **limits, constraints, and risks** you must account for before and after enabling one.

---

## 1. Introduction

A **yield backend** connects an ERC20 wrapper SuperToken (or the native token wrapper, e.g. SETH) to a yield‑generating protocol (e.g. Aave, an ERC4626 vault). On `upgrade`, underlying assets are deposited into the backend; on `downgrade`, they are withdrawn. Accrued yield increases the surplus of underlying over the SuperToken `totalSupply`, which the admin can periodically sweep to a designated surplus receiver via `withdrawSurplusFromYieldBackend`.

The backend is **hot‑pluggable**: the admin can enable or disable it, and can switch from one backend to another (conceptually: disable, then enable another). The implementation uses `delegatecall`, so all backend logic runs in the SuperToken’s context and holds no separate custody of funds.

---

## 2. Eligibility: Only Wrapper SuperTokens

A yield backend **can only be enabled for SuperTokens that wrap an underlying asset** (i.e. have a non‑zero underlying in the usual sense: they are “already something wrapped”):

- **ERC20 wrappers** (e.g. USDCx) — underlying is an ERC20.
- **Native token wrapper** (e.g. ETHx) — underlying is the chain’s native token.

**Pure SuperTokens** have no underlying and **cannot** use a yield backend.

---

## 3. Limits and Constraints

### 3.1 Native Token Wrapper (SETH): Phantom `TokenUpgraded` on Downgrade

For the **native token wrapper (using the SETH contract)** with a yield backend enabled, **downgrade** (and any backend withdrawal that sends native tokens to the SuperToken) will trigger the proxy’s `receive` hook. That hook calls `selfMint` and emits `TokenUpgraded`.

During backend‑driven withdrawals, a transient flag `_skipSelfMint` is set so that **no actual minting** occurs (otherwise the incoming native tokens would be minted again and create a mint/deposit loop). The `receive` hook, however, lives in the **proxy** and cannot see this flag. As a result:

- `selfMint` is called and returns successfully, but does **not** mint.
- The proxy still emits **`TokenUpgraded`** as it normally would when it receives native tokens.

**Implication:** Indexers, subgraphs, and off‑chain logic that treat every `TokenUpgraded` as a real mint will see **phantom** `TokenUpgraded` events on `downgrade` (and on `disableYieldBackend` when the backend withdraws to the SuperToken). These events do **not** correspond to new supply, thus offchain accounting relying on that may get out of sync.

### 3.2 Custom SuperTokens Using `selfMint` and a Yield Backend

If you operate a **custom SuperToken** whose proxy `receive` (or similar) calls `selfMint` when it receives native tokens, be aware:

- During **yield backend operations** that send native tokens to the SuperToken (e.g. AaveETH backend withdraw, or `disableYieldBackend`’s `withdrawMax`), `_skipSelfMint` is set and the **mint inside `selfMint` is skipped**.
- `selfMint` still **succeeds** (does not revert). Any logic in the proxy’s `receive` that assumes “`selfMint` succeeded ⇒ tokens were minted” would be **wrong** in this case.

You must not rely on “mint always happens when `selfMint` succeeds” when a yield backend can cause those inflows. The same applies to any other hook that infers minting from a successful `selfMint` during backend flows.

### 3.3 ERC4626: Only vaults without fees are recommended

ERC4626 vaults with deposit or withdrawal fees are not recommended, because they increase the risk of those fees exceeding the yield and thus reducing the underlying. The implementation does **not** prevent you from pointing to such a vault. It's up to the SuperToken admin to assess the risk and decide accordingly.

### 3.4 Underlying Transferred Directly to the SuperToken (Not via `upgrade`)

If **underlying tokens are sent directly to the SuperToken contract** (e.g. direct `transfer`), they are **not** deposited into the yield backend. The surplus logic used by `withdrawSurplusFromYieldBackend` assumes that (roughly) “surplus = assets held by the SuperToken in the backend and in its own balance minus `totalSupply` in underlying terms.” Excess underlying that was never deposited can make the computed surplus **larger than what is actually withdrawable** from the backend. In that situation, **`withdrawSurplusFromYieldBackend` can revert** when the backend tries to withdraw more than it has.

This is expected to be very unlikely to happen, and not mitigated in the current implementation. If it happens, the admin can **disable** the yield backend (withdrawing all positions) and then **re‑enable** it in order to have all underlying deposited and regain access to the surplus.

## 4. Extraordinary Protocol States — SuperToken Operations Can Fail

The following are **external** to the SuperToken: they depend on the state of Aave, the ERC4626 vault, or similar. When they occur, the corresponding SuperToken operations can **revert**.

### 4.1 Aave: Withdrawal / Liquidity Shortages

- **Aave withdrawals** (used in `downgrade`, `disableYieldBackend`, and `withdrawSurplusFromYieldBackend`) can **fail** when the pool has **liquidity shortages** (e.g. high utilization or paused).
- In that case, **`disableYieldBackend`** (which calls `withdrawMax`) and possibly **`downgrade`** can **temporarily fail** until the situation is resolved.

### 4.2 Yield Backend Deposit Failures (Upgrade Blocked)

When a **deposit into the yield backend fails** (e.g. protocol **paused**, **supply cap** reached, or vault in a bad state), **`upgrade`** will also **fail**, because `upgrade` deposits the incoming underlying into the backend. If this situation persists, the SuperToken admin may want to disable the yield backend.

### 4.3 ERC4626: Distressed Vaults

- **Disabling an ERC4626 yield backend while the vault is in distress** (e.g. shutdown, withdrawal limits, or similar) can lead to **`withdrawMax`** (and thus **`disableYieldBackend`**) **failing** or only partially succeeding. In the worst case, **deposits may not be fully withdrawn**; the SuperToken contract would still own the vault shares, but they might be difficult or impossible to redeem until the vault recovers. If the SuperToken functionality is degraded by that and `disableYieldBackend` reverts, the SuperToken admin still has the option to do a SuperToken logic upgrade providing a code path to recover in the best possible way.

---

## 5. Economic Risk: Rounding and Dust (Griefing)

### 5.1 What Happens

Aave and ERC4626 internally have a scaler for keeping track of the (compounding) yield. The related calculations on deposit and withdraw lead to small rounding errors, favoring the yield protocol.

A **malicious actor** could **abuse** this by performing **many small `downgrade` transactions** to accumulate such micro‑losses and thereby reduce yield, potentially even turning it negative.

### 5.2 Design Choice: Accept the Risk, Admin Assesses

After deliberation, this risk was **accepted** in the current implementation in favor of **simplicity**, with the **SuperToken admin responsible** for a **quantitative assessment** before enabling a yield backend. Reasons include:

1. **UX and integrations:** The potential mitigation of allowing the actual `downgrade` amount to differ from the requested amount would be inconvenient and could break integrations that assume those amounts to match.
2. **Attacker economics:** There is **no net economic incentive** for an attacker; the cost (gas) is borne by them, and they do not receive the lost dust.
3. **Bounded loss:** The **maximum loss per transaction** is constrained by: asset decimals, the scaler value and chain throughput. These are not expected to suddenly and unexpectedly change by orders of magnitude.
4. **Future changes:** If the need arises, a later implementation might **decouple** deposit/withdraw in the backend from `upgrade`/`downgrade`, which would neutralize this risk.

In practice this risk is usually economically relevant only for tokens not using the common 18 decimals precision, which notably includes USDC and WBTC pools on Aave.
In such cases a quantitative assessment is recommended, see next section.
**monitoring of downgrade activity** is **recommended** so any abnormal patterns can be detected early.

### 5.3 Quantitative Assessment for USDC on Base with Aave

A **risk assessment for USDC on Base** (see [protocol‑monorepo#2125](https://github.com/superfluid-org/protocol-monorepo/issues/2125)) showed that, under **current** constraints:

**In order to cause a loss of 1 USDC, a griefer would need to spend min 150$ worth of tx fees** with the gas price at 0.0005 gwei ([current floor price of Base](https://base-l2.statuspage.io/incidents/lyhrg67gqn38) - assuming no blob cost).

Note that the griefer would not get the 1 USDC, it would just withhold it from the SF protocol, at a high cost.

Even if somebody would go and do that, this could happen in the following unrealistic, but theoretically possible worst case scenario:
- utilize the full sustained (EIP-1559-targeted utilization) Base gas capacity of 62,500,000 gas per block
- pay just the floor gas price
This assumes there's ZERO other transactions on Base.

In this scenario the griefer could withhold ~1.125 USDC per hour from SF protocol by using all Base block space to accumulate rounding errors with repeated `downgrade` transactions.
While that's not a negligible amount, it would still be below the yield generated during the same time period with the current USDCx supply of ~400k and current pool interest rate.

### 5.5 When *Not* to Use This Implementation

WBTC on Aave may not be safe to use with this implementation. While 8 decimals is more than the 6 decimals of USDC, 1 wei of WBTC is worth approximately 100x more than 1 wei of USDC (at current market rates), thus the max. damage an attacker could cause is also 100x larger.

Risk factors:
- high value of 1 wei of the pool asset
- large scaler value (high compound yield accumulated over the lifetime of the pool/vault)
- high throughput chain
- low transaction fees

It's the responsibility of the SuperToken admin to assess the risk and decide accordingly.

---

## 6. Summary Checklist for Admins

Before **enabling** a yield backend:

- [ ] SuperToken is a **wrapper** (ERC20 or native, e.g. SETH), **not** a pure SuperToken.
- [ ] For **ERC4626**: the vault has **no** deposit/withdrawal fees.
- [ ] For **Aave / ERC4626**: you have assessed **rounding/dust** risk (decimals, `liquidityIndex`, throughput), especially if the asset pool/vault doesn't use 18 decimals.
- [ ] You accept that **`upgrade`**, **`downgrade`**, **`disableYieldBackend`**, and **`withdrawSurplusFromYieldBackend`** can **fail** when the underlying protocol is paused, capped, illiquid, or in distress.

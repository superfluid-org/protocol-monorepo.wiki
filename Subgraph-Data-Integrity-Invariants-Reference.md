## Summary
Below are the invariants we are validating in our Subgraph Data Integrity scripts.

## Account Invariants

* A.0: Balance data matching: `Real Time Balance (availableBalance + deposit + owedDeposit) === Subgraph Calculated Balance`
* A.1: CFA on-chain data matching subgraph data
  * A.1.a: Flow data matching => `{ timestamp, flowRate }`
  * A.1.b: Net flow
* A.2: IDA on-chain data matching subgraph data
  * A.2.a: Index data matching => `{ exist, indexValue, totalUnitsApproved, totalUnitsPending }`
  * A.2.b: Subscription data matching => `{ exist, approved, units, pendingDistribution }`

## Global Invariants

* G.0: Total supply should match super token assets under management
  * AUM: `underlyingToken.balanceOf(superToken address)`
* G.1: CFA total net flow === zero
* G.2: IDA total subscriber units === total index units
* G.3: SuperTokens w/ underlying Token, underlying Token supply >= sum RTB of token
* G.4: Subgraph CFA/IDA events length === on-chain CFA/IDA events length AND properties are matching
The token contract that can upgrade any ERC20 token with realtime finance
capabilities, while being ERC20 compatible itself.

Upgrade/Downgrade
-----------------

In order to obtain the realtime finance capabilities, the users need to
upgrade their tokens first. In doing so, the user transfers their underlying
tokens to the SuperToken contract, and SuperToken starts to manage user
token balances together with realtime financial agreements that users will
sign with.

Users can also downgrade the tokens back to its underlying tokens any time.

The upgraded tokens are sometimes also referred as _super tokens_.

Realtime Balance
----------------

The realtime finance capabilities are provides through the [[super agreement]].

The realtime balance of the amount of tokens owned by the user are enforced
by these agreements.

The token contract should store agreement state for each user and agreement.
Each time the agreement is started, changed or ended will affect the states of
its parties.

As long as the agreement condition is not changed, a user's realtime balance
is at any given future time is:

```
SUM(agreement.balanceOf(user, future_time) for all agreements of the user)
```

This way we only settle agreements on-chain, instead of for each balance change
(aka. transactions), thus enabling the efficient realtime finance value exchanges.

Supported Agreements
--------------------

The [[governance|super token registry#governance]] decides what [[scalable super agreement]] are permissible in super tokens.

Permissions
-----------

Similar to `ERC20.approve`, users may approve external contract to manage its
balances and agreements.

Unlike `ERC20.approve`, [[super token registry]] manages a global
permission configuration for each account. This avoids users needing to apply
the same permission for each new super tokens.

Being ERC20 compatible, `ERC20.approve` is also supported. But it cannot
manage the super agreements.

Solvency Mechanism
------------------

### Margin Requirement

Margin is denominated in underlying tokens.

If the token doesn't have a uniswap-like price oracle, it might not be supported by existing solvency agents, due to uncertainty of the value of the tokens.

```
- max(1 hour of liquidity, minimal_margin_requirement)
```

Margin requirement is independent for each signed agreement.???

Batch operation can be used to save gas, but it needs to prevent solvency agent to maximize number of foreclosures.

Sponsored margin pool? `FlowAgreement.createFlow`.

Use ETH for margin pool instead??

Shitcoin sponsored margin pool??

Solvency agent also wants a percentage exposure to the agreement value?

Dual margin fee: one in gas token fixed for each agreement, one variable in native token up to 1 hour of liquidity.

Meta Transaction Support
------------------------

TBD.

## Yield Backends

### Requirement

1) Reasonable Same-Tx Asset Bleeding Rule

Within an atomic transaction, after first `IYieldBackend.deposit(underlyingAmount)`, then `IYieldBackend.withdraw(underlyingAmount)`, the SuperToken may be left with fewer yield-bearing assets. A quantitative analysis of this introduced error must be provided to ensure that this cannot be abused cheaply. This analysis should be done both empirically and analytically (by reading code, e.g.)

2) Withdraw Emergency Rule

a. If the yield backend halts withdrawals, the Super token also halts downgrading.

### Aave Case

### Spark Case

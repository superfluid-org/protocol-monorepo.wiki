## Implementation Notes

### Underlying Amount Conversions

* It is exposed as part of the Super Token interface (since Super Token v1.0.0). See `toUnderlyingAmount`.
* When upgrading, the actual upgraded amount may be different from the requested amount (see actualUpgradedAmount in _upgrade, which could be an addition to the Super Token interface return result in the future.)
- When downgrading, a similar adjustment to the upgrading process happens.

### Self Mint/Burn Functions

See [[About Custom Super Token]].

Date: 2021-03-08

# Resolution

After the community member deployment, transfer the governance to a new "SuperfluidOwnableGovernance" instance with the following initial  settings:

* rewardAddress: `0x11102d5aEf029A4B2c85a90aB1976a7b38CE574d` (Superfluid Protocol Admin)
* CFAv1LiquidationPeriod: `14400` (4 hours)

# Execution Logs

## Initialization
```
> protocolAdmin = "0x1EB3FAA360bF1f093F5A18d21f21f13D769d044A"
> host = await ISuperfluid.at("0x3E14dC1b13c488a8d5D310918780c983bD5982E7")
```

## Create new Governance

```
> gov = await SuperfluidOwnableGovernance.new()
> gov.address
'0x11102d5aEf029A4B2c85a90aB1976a7b38CE574d'
> gov.setRewardAddress(host.address, "0x0000000000000000000000000000000000000000", protocolAdmin)
> gov.setCFAv1LiquidationPeriod(host.address, "0x0000000000000000000000000000000000000000", "14400")
> gov.transferOwnership(protocolAdmin)
```

## Replace Governance

```
> gov.contract.methods.replaceGovernance(host.address, gov.address).encodeABI()
'0x44864b250000000000000000000000003e14dc1b13c488a8d5d310918780c983bd5982e700000000000000000000000011102d5aef029a4b2c85a90ab1976a7b38ce574d'
> currentGovAddress = await host.getGovernance()
> currentGovAddress
0x937DF09E7d7F2FC9B3cedc1D099c27c43eB346b7
```

- Use remix to `submitTransaction` to the `currentGovAddress` with the data above.
- One Additional MultiSig confirm transactions.


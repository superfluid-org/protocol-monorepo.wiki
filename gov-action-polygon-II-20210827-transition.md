Date: 2021-08-27

# Resolution

An upgradable contract `SuperfluidOwnableGovernanceII` was deployed and settings from the previous deployment were replicated.

# Execution Logs

## Initialization

```
> protocolAdmin = "0x1EB3FAA360bF1f093F5A18d21f21f13D769d044A"
> host = await ISuperfluid.at("0x3E14dC1b13c488a8d5D310918780c983bD5982E7")
> oldGov = await SuperfluidOwnableGovernance.at(await host.getGovernance())
> oldGov.address
'0x11102d5aEf029A4B2c85a90aB1976a7b38CE574d'
> cfaLiquidationPeriod = await oldGov.getCFAv1LiquidationPeriod(host.address, "0x0000000000000000000000000000000000000000")
> cfaLiquidationPeriod.toString()
'14400'
> rewardAddress = await oldGov.getRewardAddress(host.address, "0x0000000000000000000000000000000000000000")
> rewardAddress
'0x1EB3FAA360bF1f093F5A18d21f21f13D769d044A'
```

## Create new Governance

```
> govProxy = await SuperfluidGovernanceIIProxy.new()
> govProxy.address
'0x3AD3f7A0965Ce6f9358AD5CCE86Bc2b05F1EE087'
> govLogic = await SuperfluidGovernanceII.new()
> govLogic.address
'0x6a304ca68995ee44591b1c8587D13F7774b7490A'
> govProxy.initializeProxy(govLogic.address)
> gov = await SuperfluidGovernanceII.at(govProxy.address)

> gov.setRewardAddress(host.address, "0x0000000000000000000000000000000000000000", rewardAddress)
> gov.setCFAv1LiquidationPeriod(host.address, "0x0000000000000000000000000000000000000000", cfaLiquidationPeriod)

> gov.enableTrustedForwarder(host.address, "0x0000000000000000000000000000000000000000", "0x86C80a8aa58e0A4fa09A69624c31Ab2a6CAD56b8")
> gov.transferOwnership(protocolAdmin)

```

## Replace Governance

The old governance contract was then replaced by protocol admin (multisig).
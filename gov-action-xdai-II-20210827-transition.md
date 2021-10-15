Date: 2021-08-27

# Resolution

An upgradable contract `SuperfluidOwnableGovernanceII` was deployed and settings from the previous deployment were replicated.

# Execution Logs

## Initialization

```
> protocolAdmin = "0x8e8F05f1aD16D20e66Bd0922b510332104ddAc7B"
> host = await ISuperfluid.at("0x2dFe937cD98Ab92e59cF3139138f18c823a4efE7")
> oldGov = await SuperfluidOwnableGovernance.at(await host.getGovernance())
> oldGov.address
'0x7e2647470764c9121FC6Dac303f328D76e326a24'
> cfaLiquidationPeriod = await oldGov.getCFAv1LiquidationPeriod(host.address, "0x0000000000000000000000000000000000000000")
> cfaLiquidationPeriod.toString()
'14400'
> rewardAddress = await oldGov.getRewardAddress(host.address, "0x0000000000000000000000000000000000000000")
> rewardAddress
'0x8e8F05f1aD16D20e66Bd0922b510332104ddAc7B'
```

## Create new Governance

```
> govProxy = await SuperfluidGovernanceIIProxy.new()
> govProxy.address
'0xaCc7380323681fdb8a0B9F2FE7d69dDFf0664478'
> govLogic = await SuperfluidGovernanceII.new()
> govLogic.address
'0x41CDbF9bf562C5964F06C7E4D356607f18f97af7'
> govProxy.initializeProxy(govLogic.address)
> gov = await SuperfluidGovernanceII.at(govProxy.address)

> gov.setRewardAddress(host.address, "0x0000000000000000000000000000000000000000", rewardAddress)
> gov.setCFAv1LiquidationPeriod(host.address, "0x0000000000000000000000000000000000000000", cfaLiquidationPeriod)

> gov.transferOwnership(protocolAdmin)
```

## Replace Governance

The old governance contract was then replaced by protocol admin (multisig).
Date: 2021-03-08

# Resolution

After the community member deployment, transfer the governance to a new "SuperfluidOwnableGovernance" instance with the following initial  settings:

* rewardAddress: `0x8e8F05f1aD16D20e66Bd0922b510332104ddAc7B` (Superfluid Protocol Admin)
* CFAv1LiquidationPeriod: `14400` (4 hours)

# Execution Logs

## Initialization

```
> protocolAdmin="0x8e8F05f1aD16D20e66Bd0922b510332104ddAc7B"
> host = await ISuperfluid.at("0x2dFe937cD98Ab92e59cF3139138f18c823a4efE7")
```

## Create new Governance

```
> gov = await SuperfluidOwnableGovernance.new()
> gov.address
0x7e2647470764c9121FC6Dac303f328D76e326a24
> gov.setRewardAddress(host.address, "0x0000000000000000000000000000000000000000", protocolAdmin)
> gov.setCFAv1LiquidationPeriod(host.address, "0x0000000000000000000000000000000000000000", "14400")
> gov.transferOwnership(protocolAdmin)
```

## Replace Governance

```
> gov.contract.methods.replaceGovernance(host.address, gov.address).encodeABI()
'0x44864b250000000000000000000000002dfe937cd98ab92e59cf3139138f18c823a4efe70000000000000000000000007e2647470764c9121fc6dac303f328d76e326a24'
> currentGovAddress = await host.getGovernance()
> currentGovAddress
0x6f088894012033d33a6a3338B167717c26DcbCf9
```

- Use remix to `submitTransaction` to the `currentGovAddress` with the data above.
- One Additional MultiSig confirm transactions.


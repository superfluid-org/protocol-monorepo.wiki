Date: 2021-03-23

Network: matic

Governance: Superfluid Governance I

## Resolution

After the release of [@superfluid-finance/ethereum-contracts@v1.0.0-rc2](https://www.npmjs.com/package/@superfluid-finance/ethereum-contracts/v/1.0.0-rc.2), which includes fixes in CFA, Superfluid Host Contracts and Super Token logic contract. The governance will upgrade these contracts to the latest build, and also update token logic of existing tokens including ETHx, USDCx, DAIx, WBTCx.

## Execution Logs

```
$ git rev-parse HEAD
ed214bf55ee0a68fa7cf1966344078aa353a4ece

$ npx truffle --network matic console

### Initialize
truffle(matic)> SDK=require("../js-sdk")
truffle(matic)> sf = new SDK.Framework({ version: "v1", web3 })
truffle(matic)> sf.initialize()
Initializing Superfluid Framework...
networkType private
chainId 137
Using @superfluid-finance/js-sdk in a non-native Truffle environment.
                Peer dependency @truffle/contract is required.
Set default from address to the first account 0xd66E40b0c30595bEc72153B502aC1E0c4785991B
Resolver at 0xE0cc76334405EE8b39213E620587d815967af39C
Resolving contracts with version v1
Superfluid host contract: TruffleContract .host @0x3E14dC1b13c488a8d5D310918780c983bD5982E7
ConstantFlowAgreementV1: TruffleContract .agreements.cfa @0x6EeE6060f715257b970700bc2656De21dEdF074C | Helper .cfa
InstantDistributionAgreementV1: TruffleContract .agreements.ida @0xB0aABBA4B2783A72C52956CDEF62d438ecA2d7a1 | Helper .ida
Superfluid Framework initialized.
truffle(matic)> host = await Superfluid.at(sf.host.address)
truffle(matic)> gov = await ISuperfluidGovernance.at(await host.getGovernance())
truffle(matic)> gov.address
'0x11102d5aEf029A4B2c85a90aB1976a7b38CE574d'
truffle(matic)> sf.resolver.address
'0xE0cc76334405EE8b39213E620587d815967af39C'
truffle(matic)> resolver = await TestResolver.at(sf.resolver.address)
truffle(matic)> resolver.address
'0xE0cc76334405EE8b39213E620587d815967af39C'
truffle(matic)> resolver.address
'0xE0cc76334405EE8b39213E620587d815967af39C'

### Create New Logic Contracts

truffle(matic)> newHostLogic = await Superfluid.new(false, true)
truffle(matic)> newHostLogic.address
'0xea8b224eDD3e342DEb514C4176c2E72Bcce6fFF9'

truffle(matic)> newFactoryLogic = await SuperTokenFactory.new(host.address)
truffle(matic)> newFactoryLogic.address
'0x71746f79A31cC5d825AE5EAf2eB3B5AAc8916CB0'

truffle(matic)> newCFALogic = await ConstantFlowAgreementV1.new()
truffle(matic)> newCFALogic.address
'0xc6b08d066Ba0185DaF047048F39d1FdEe5e87692'

### Create Transaction Data

// updateContracts
truffle(matic)> gov.contract.methods.updateContracts(host.address, newHostLogic.address, [newCFALogic.address], newFactoryLogic.address).encodeABI()
'0x427942a40000000000000000000000003e14dc1b13c488a8d5d310918780c983bd5982e7000000000000000000000000ea8b224edd3e342deb514c4176c2e72bcce6fff9000000000000000000000000000000000000000000000000000000000000008000000000000000000000000071746f79a31cc5d825ae5eaf2eb3b5aac8916cb00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c6b08d066ba0185daf047048f39d1fdee5e87692'

// updateSuperTokenLogic ETHx
truffle(matic)> gov.contract.methods.updateSuperTokenLogic(host.address, "0x27e1e4E6BC79D93032abef01025811B7E4727e85").encodeABI()
'0xfa6e0cfe0000000000000000000000003e14dc1b13c488a8d5d310918780c983bd5982e700000000000000000000000027e1e4e6bc79d93032abef01025811b7e4727e85'

// updateSuperTokenLogic USDCx
truffle(matic)> gov.contract.methods.updateSuperTokenLogic(host.address, "0xCAa7349CEA390F89641fe306D93591f87595dc1F").encodeABI()
'0xfa6e0cfe0000000000000000000000003e14dc1b13c488a8d5d310918780c983bd5982e7000000000000000000000000caa7349cea390f89641fe306d93591f87595dc1f'

// updateSuperTokenLogic DAIx
truffle(matic)> gov.contract.methods.updateSuperTokenLogic(host.address, "0x1305F6B6Df9Dc47159D12Eb7aC2804d4A33173c2").encodeABI()
'0xfa6e0cfe0000000000000000000000003e14dc1b13c488a8d5d310918780c983bd5982e70000000000000000000000001305f6b6df9dc47159d12eb7ac2804d4a33173c2'

// updateSuperTokenLogic WBTCx
truffle(matic)> gov.contract.methods.updateSuperTokenLogic(host.address, "0x4086eBf75233e8492F1BCDa41C7f2A8288c2fB92").encodeABI()
'0xfa6e0cfe0000000000000000000000003e14dc1b13c488a8d5d310918780c983bd5982e70000000000000000000000004086ebf75233e8492f1bcda41c7f2a8288c2fb92'

### Submit Transactions

* Add `IMultiSigWallet` to remix:

interface IMultiSigWallet {
    function submitTransaction(address destination, uint value, bytes calldata data)
        external
        returns (uint transactionId);
}

* Submit transactions to targeting governance address `0x11102d5aEf029A4B2c85a90aB1976a7b38CE574d` and function `submitTransaction`:
  - [x] gov.updateContracts (needing 5M gas limit)
  - [x] gov.updateSuperTokenLogic for ETHx
  - [x] gov.updateSuperTokenLogic for USDCx
  - [x] gov.updateSuperTokenLogic for DAIx
  - [x] gov.updateSuperTokenLogic for WBTCx

* Confirm the transactions with 5M gas limit.

```

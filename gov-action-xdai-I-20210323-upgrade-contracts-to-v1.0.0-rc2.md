Date: 2021-03-23

Network: xDAI

Governance: Superfluid Governance I

## Resolution

After the release of [@superfluid-finance/ethereum-contracts@v1.0.0-rc2](https://www.npmjs.com/package/@superfluid-finance/ethereum-contracts/v/1.0.0-rc.2), which includes fixes in CFA, Superfluid Host Contracts and Super Token logic contract. The governance will upgrade these contracts to the latest build, and also update token logic of existing tokens, including ETHX, and MIVA.

## Execution Logs

```
$ git rev-parse HEAD
ed214bf55ee0a68fa7cf1966344078aa353a4ece

$ npx truffle --network xdai console

### Initialize
truffle(xdai)> SDK=require("../js-sdk")
truffle(xdai)> sf = new SDK.Framework({ version: "v1", web3 })
truffle(xdai)> sf.initialize()
Initializing Superfluid Framework...
networkType private
chainId 100
Using @superfluid-finance/js-sdk in a non-native Truffle environment.
                Peer dependency @truffle/contract is required.
Set default from address to the first account 0xd66E40b0c30595bEc72153B502aC1E0c4785991B
Resolver at 0xD2009765189164b495c110D61e4D301729079911
Resolving contracts with version v1
Superfluid host contract: TruffleContract .host @0x2dFe937cD98Ab92e59cF3139138f18c823a4efE7
ConstantFlowAgreementV1: TruffleContract .agreements.cfa @0xEbdA4ceF883A7B12c4E669Ebc58927FBa8447C7D | Helper .cfa
InstantDistributionAgreementV1: TruffleContract .agreements.ida @0x7888ac96F987Eb10E291F34851ae0266eF912081 | Helper .ida
Superfluid Framework initialized.

truffle(xdai)> host = await Superfluid.at(sf.host.address)
truffle(xdai)> gov = await ISuperfluidGovernance.at(await host.getGovernance())
truffle(xdai)> gov.address
'0x7e2647470764c9121FC6Dac303f328D76e326a24'
truffle(xdai)> sf.resolver.address
'0xD2009765189164b495c110D61e4D301729079911'
truffle(xdai)> resolver = await TestResolver.at(sf.resolver.address)

### Create New Logic Contracts

truffle(xdai)> newHostLogic = await Superfluid.new(false, true)
truffle(xdai)> newHostLogic.address
'0xCD68eCF79362C4568a4f5b22C9fd42474f470EBa'

truffle(xdai)> newFactoryLogic = await SuperTokenFactory.new(host.address)
truffle(xdai)> newFactoryLogic.address
'0xe196a9410778272f3a34996476644BE4dbE179d8'

truffle(xdai)> newCFALogic = await ConstantFlowAgreementV1.new()
truffle(xdai)> newCFALogic.address
'0x1281477cba47a861ab9bdF4994e3e9D809A4fdb6'

### Create Transaction Data

// Update Contracts
truffle(xdai)> gov.contract.methods.updateContracts(host.address, newHostLogic.address, [newCFALogic.address], newFactoryLogic.address).encodeABI()
'0x427942a40000000000000000000000002dfe937cd98ab92e59cf3139138f18c823a4efe7000000000000000000000000cd68ecf79362c4568a4f5b22c9fd42474f470eba0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000e196a9410778272f3a34996476644be4dbe179d800000000000000000000000000000000000000000000000000000000000000010000000000000000000000001281477cba47a861ab9bdf4994e3e9d809a4fdb6'

// ETHx
truffle(xdai)> gov.contract.methods.updateSuperTokenLogic(host.address, "0x9757d68A4273635c69D93B84ee3cdac2304DD467").encodeABI()
'0xfa6e0cfe0000000000000000000000002dfe937cd98ab92e59cf3139138f18c823a4efe70000000000000000000000009757d68a4273635c69d93b84ee3cdac2304dd467'

// MIVA
truffle(xdai)> gov.contract.methods.updateSuperTokenLogic(host.address, "0x63e62989D9EB2d37dfDB1F93A22f063635b07d51").encodeABI()
'0xfa6e0cfe0000000000000000000000002dfe937cd98ab92e59cf3139138f18c823a4efe700000000000000000000000063e62989d9eb2d37dfdb1f93a22f063635b07d51'

### Submit Transactions

* Add `IMultiSigWallet` to remix:

interface IMultiSigWallet {
    function submitTransaction(address destination, uint value, bytes calldata data)
        external
        returns (uint transactionId);
}

* Submit transactions to targeting governance address `0x7e2647470764c9121FC6Dac303f328D76e326a24` and function `submitTransaction`:
  - [x] gov.updateContracts (needing 5M gas limit)
  - [x] gov.updateSuperTokenLogic for ETHx
  - [x] gov.updateSuperTokenLogic for MIVA

* Confirm the transactions.

```



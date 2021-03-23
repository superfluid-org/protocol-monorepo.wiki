Date: 2021-03-23

Network: xDAI

Governance: Superfluid Governance I

## Resolution

MIVA Token is a native Super Token of the [Minerva Cash](https://minerva.cash/) project. Upon their token listing request and validation of the [contract source](https://repo.sourcify.dev/contracts/partial_match/100/0x63e62989D9EB2d37dfDB1F93A22f063635b07d51/), the governance decides to list the tokens in the official resolver.

## Execution Logs

```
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
truffle(xdai)> resolver = await TestResolver.at(sf.resolver.address)

### Listing Transaction Data

truffle(xdai)> mivaToken = await SuperToken.at("0x63e62989D9EB2d37dfDB1F93A22f063635b07d51")
truffle(xdai)> resolver.contract.methods.set("supertokens.v1.MIVA", mivaToken.address).encodeABI()
'0xa815ff15000000000000000000000000000000000000000000000000000000000000004000000000000000000000000063e62989d9eb2d37dfdb1f93a22f063635b07d5100000000000000000000000000000000000000000000000000000000000000137375706572746f6b656e732e76312e4d49564100000000000000000000000000'

### Submit Transactions

* Add `IMultiSigWallet` to remix:

interface IMultiSigWallet {
    function submitTransaction(address destination, uint value, bytes calldata data)
        external
        returns (uint transactionId);
}

* Submit transactions to targeting resolver address resolver.address and function `submitTransaction` of the transaction data.

* Confirm the transactions.

### Verification

truffle(xdai)> sf.resolver.get("supertokens.v1.MIVA")
'0x63e62989D9EB2d37dfDB1F93A22f063635b07d51'

```

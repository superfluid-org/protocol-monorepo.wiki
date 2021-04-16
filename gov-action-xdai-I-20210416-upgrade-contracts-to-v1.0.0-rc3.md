Date: 2021-04-16

Network: xdai

Governance: Superfluid Governance I

Status: Resolved

# Resolution

After the release of [@superfluid-finance/ethereum-contracts@v1.0.0-rc3](https://github.com/superfluid-finance/protocol-monorepo/releases/tag/ethereum-contracts%40v1.0.0-rc.3), the governance will upgrade Superfluid Framework to the latest build, and also update token logic of existing listed tokens including xDAIx, ETHx, MIVA, WORKtx.

# Execution Logs

**Code Revision**

```
$ git rev-parse HEAD
eab70d225e8f0aacc78b26994b0ebb87aa9d641a
```

**Update Superfluid Framework**

```
$ NO_NEW_GOVERNANCE=yes GOVERNANCE_TYPE=MULTISIG RELEASE_VERSION=v1 npx truffle --network xdai exec scripts/deploy-framework.js
Using network 'xdai'.

======== Deploying superfluid framework ========
reset superfluid framework:  false
chain ID:  100
protocol release version: v1
Checking ERC1820 deployment at 0x1820a4B7618BdE71Dce8cdc73aAB6C95905faD24
ERC1820 is already deployoed.
Using @superfluid-finance/js-sdk within a Truffle native environment.
                Truffle artifacts must be present.
Resolver address 0xD2009765189164b495c110D61e4D301729079911
Superfluid.v1 address 0x2dFe937cD98Ab92e59cF3139138f18c823a4efE7
Superfluid does not need new deployment.
Governance address 0x7e2647470764c9121FC6Dac303f328D76e326a24
Superfluid logic code has changed
SuperfluidLogic.new: started
SuperfluidLogic.new: done, gas used 4412194, gas price 1 Gwei
Superfluid new logic code address 0x1b0aF1c3DC92032989Bd31D91055A9Ab4676Db2b
ConstantFlowAgreementV1 logic code has changed
ConstantFlowAgreementV1.new: started
ConstantFlowAgreementV1.new: done, gas used 4069280, gas price 1 Gwei
New ConstantFlowAgreementV1 address 0xa3A9ea95b47048DE2F4Cac464D5d944bd9f7578a
ConstantFlowAgreementV1 new logic code address 0xa3A9ea95b47048DE2F4Cac464D5d944bd9f7578a
InstantDistributionAgreementV1 logic code has changed
InstantDistributionAgreementV1.new: started
InstantDistributionAgreementV1.new: done, gas used 5350958, gas price 1 Gwei
New InstantDistributionAgreementV1 address 0x44B0E0b813371a1168c5d9d47DEA074c68116DfD
InstantDistributionAgreementV1 new logic code address 0x44B0E0b813371a1168c5d9d47DEA074c68116DfD
SuperTokenFactory logic code has changed
SuperTokenFactoryHelper.new: started
SuperTokenFactoryHelper.new: done, gas used 4457134, gas price 1 Gwei
SuperTokenFactory.new: started
SuperTokenFactory.new: done, gas used 1031020, gas price 1 Gwei
SuperTokenFactory new logic code address 0x0872d200F74e4a45e830EccC9e8b8f605Df7cE06
Governance type: MultiSig
MultiSig address:  0x8e8F05f1aD16D20e66Bd0922b510332104ddAc7B
MultiSig data 0x427942a40000000000000000000000002dfe937cd98ab92e59cf3139138f18c823a4efe70000000000000000000000001b0af1c3dc92032989bd31d91055a9ab4676db2b00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000872d200f74e4a45e830eccc9e8b8f605df7ce060000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a3a9ea95b47048de2f4cac464d5d944bd9f7578a00000000000000000000000044b0e0b813371a1168c5d9d47dea074c68116dfd
multis.submitTransaction: started
multis.submitTransaction: done, gas used 282033, gas price 1 Gwei
======== Superfluid framework deployed ========
```

**Update SuperToken Logic**

```
$ for i in xDAIx ETHx MIVA WORKtx;do GOVERNANCE_TYPE=MULTISIG RELEASE_VERSION=v1 npx truffle --network xdai exec scripts/deploy-super-token.js : $i;done

Using network 'xdai'.

======== Deploying super token ========
Colon arguments [ 'xDAIx' ]
Underlying token name xDAIx
reset token:  false
chain ID:  100
protocol release version: v1
Initializing Superfluid Framework...
networkType private
chainId 100
Using @superfluid-finance/js-sdk within a Truffle native environment.
                Truffle artifacts must be present.
Resolver at 0xD2009765189164b495c110D61e4D301729079911
Resolving contracts with version v1
Superfluid host contract: TruffleContract .host 0x2dFe937cD98Ab92e59cF3139138f18c823a4efE7
ConstantFlowAgreementV1: TruffleContract .agreements.cfa | Helper .cfa 0xEbdA4ceF883A7B12c4E669Ebc58927FBa8447C7D
InstantDistributionAgreementV1: TruffleContract .agreements.ida | Helper .ida 0x7888ac96F987Eb10E291F34851ae0266eF912081
Superfluid Framework initialized.
SuperToken key at the resolver:  supertokens.v1.xDAIx
SuperToken address:  0x59988e47A3503AaFaA0368b9deF095c818Fdca01
The superToken already registered.
Latest SuperToken logic address 0x01374a350809A3B4031C5B9bF627cEB9a6879052
Current SuperToken logic address 0x5910683493f5f8242C5951e3b6E074F67E758882
SuperToken logic needs to be updated.
Updating supertoken's logic....
Governance type: MultiSig
MultiSig address:  0x8e8F05f1aD16D20e66Bd0922b510332104ddAc7B
MultiSig data 0xfa6e0cfe0000000000000000000000002dfe937cd98ab92e59cf3139138f18c823a4efe700000000000000000000000059988e47a3503aafaa0368b9def095c818fdca01
multis.submitTransaction: started
multis.submitTransaction: done, gas used 180281, gas price 1 Gwei
======== Super token deployed ========
Using network 'xdai'.

======== Deploying super token ========
Colon arguments [ 'ETHx' ]
Underlying token name ETHx
reset token:  false
chain ID:  100
protocol release version: v1
Initializing Superfluid Framework...
networkType private
chainId 100
Using @superfluid-finance/js-sdk within a Truffle native environment.
                Truffle artifacts must be present.
Resolver at 0xD2009765189164b495c110D61e4D301729079911
Resolving contracts with version v1
Superfluid host contract: TruffleContract .host 0x2dFe937cD98Ab92e59cF3139138f18c823a4efE7
ConstantFlowAgreementV1: TruffleContract .agreements.cfa | Helper .cfa 0xEbdA4ceF883A7B12c4E669Ebc58927FBa8447C7D
InstantDistributionAgreementV1: TruffleContract .agreements.ida | Helper .ida 0x7888ac96F987Eb10E291F34851ae0266eF912081
Superfluid Framework initialized.
SuperToken key at the resolver:  supertokens.v1.ETHx
SuperToken address:  0x9757d68A4273635c69D93B84ee3cdac2304DD467
The superToken already registered.
Latest SuperToken logic address 0x01374a350809A3B4031C5B9bF627cEB9a6879052
Current SuperToken logic address 0x5910683493f5f8242C5951e3b6E074F67E758882
SuperToken logic needs to be updated.
Updating supertoken's logic....
Governance type: MultiSig
MultiSig address:  0x8e8F05f1aD16D20e66Bd0922b510332104ddAc7B
MultiSig data 0xfa6e0cfe0000000000000000000000002dfe937cd98ab92e59cf3139138f18c823a4efe70000000000000000000000009757d68a4273635c69d93b84ee3cdac2304dd467
multis.submitTransaction: started
multis.submitTransaction: done, gas used 180281, gas price 1 Gwei
======== Super token deployed ========
Using network 'xdai'.

======== Deploying super token ========
Colon arguments [ 'MIVA' ]
Underlying token name MIVA
reset token:  false
chain ID:  100
protocol release version: v1
Initializing Superfluid Framework...
networkType private
chainId 100
Using @superfluid-finance/js-sdk within a Truffle native environment.
                Truffle artifacts must be present.
Resolver at 0xD2009765189164b495c110D61e4D301729079911
Resolving contracts with version v1
Superfluid host contract: TruffleContract .host 0x2dFe937cD98Ab92e59cF3139138f18c823a4efE7
ConstantFlowAgreementV1: TruffleContract .agreements.cfa | Helper .cfa 0xEbdA4ceF883A7B12c4E669Ebc58927FBa8447C7D
InstantDistributionAgreementV1: TruffleContract .agreements.ida | Helper .ida 0x7888ac96F987Eb10E291F34851ae0266eF912081
Superfluid Framework initialized.
SuperToken key at the resolver:  supertokens.v1.MIVA
SuperToken address:  0x63e62989D9EB2d37dfDB1F93A22f063635b07d51
The superToken already registered.
Latest SuperToken logic address 0x01374a350809A3B4031C5B9bF627cEB9a6879052
Current SuperToken logic address 0x5910683493f5f8242C5951e3b6E074F67E758882
SuperToken logic needs to be updated.
Updating supertoken's logic....
Governance type: MultiSig
MultiSig address:  0x8e8F05f1aD16D20e66Bd0922b510332104ddAc7B
MultiSig data 0xfa6e0cfe0000000000000000000000002dfe937cd98ab92e59cf3139138f18c823a4efe700000000000000000000000063e62989d9eb2d37dfdb1f93a22f063635b07d51
multis.submitTransaction: started
multis.submitTransaction: done, gas used 180281, gas price 1 Gwei
======== Super token deployed ========
Using network 'xdai'.

======== Deploying super token ========
Colon arguments [ 'WORKtx' ]
Underlying token name WORKtx
reset token:  false
chain ID:  100
protocol release version: v1
Initializing Superfluid Framework...
networkType private
chainId 100
Using @superfluid-finance/js-sdk within a Truffle native environment.
                Truffle artifacts must be present.
Resolver at 0xD2009765189164b495c110D61e4D301729079911
Resolving contracts with version v1
Superfluid host contract: TruffleContract .host 0x2dFe937cD98Ab92e59cF3139138f18c823a4efE7
ConstantFlowAgreementV1: TruffleContract .agreements.cfa | Helper .cfa 0xEbdA4ceF883A7B12c4E669Ebc58927FBa8447C7D
InstantDistributionAgreementV1: TruffleContract .agreements.ida | Helper .ida 0x7888ac96F987Eb10E291F34851ae0266eF912081
Superfluid Framework initialized.
SuperToken key at the resolver:  supertokens.v1.WORKtx
SuperToken address:  0xa025dF2bF4Ff47eC458AB41e89d3A9538a768EA9
The superToken already registered.
Latest SuperToken logic address 0x01374a350809A3B4031C5B9bF627cEB9a6879052
Current SuperToken logic address 0x5910683493f5f8242C5951e3b6E074F67E758882
SuperToken logic needs to be updated.
Updating supertoken's logic....
Governance type: MultiSig
MultiSig address:  0x8e8F05f1aD16D20e66Bd0922b510332104ddAc7B
MultiSig data 0xfa6e0cfe0000000000000000000000002dfe937cd98ab92e59cf3139138f18c823a4efe7000000000000000000000000a025df2bf4ff47ec458ab41e89d3a9538a768ea9
multis.submitTransaction: started
multis.submitTransaction: done, gas used 180281, gas price 1 Gwei
======== Super token deployed ========

```


**Confirmation**

Confirm all the transactions with sufficient gas limit.

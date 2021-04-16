Date: 2021-04-16

Network: matic

Governance: Superfluid Governance I

Status: Resolved

# Resolution

After the release of [@superfluid-finance/ethereum-contracts@v1.0.0-rc3](https://github.com/superfluid-finance/protocol-monorepo/releases/tag/ethereum-contracts%40v1.0.0-rc.3), the governance will upgrade Superfluid Framework to the latest build, and also update token logic of existing listed tokens including ETHx, USDCx, DAIx, WBTCx.

# Execution Logs

**Code Revision**

```
$ git rev-parse HEAD
eab70d225e8f0aacc78b26994b0ebb87aa9d641a
```

**Update Superfluid Framework**

```
$ GOVERNANCE_TYPE=MULTISIG RELEASE_VERSION=v1 npx truffle --network matic exec scripts/deploy-framework.js

$ NO_NEW_GOVERNANCE=yes GOVERNANCE_TYPE=MULTISIG RELEASE_VERSION=v1 npx truffle --network matic exec scripts/deploy-framework.js
Using network 'matic'.

======== Deploying superfluid framework ========
reset superfluid framework:  false
chain ID:  137
protocol release version: v1
Checking ERC1820 deployment at 0x1820a4B7618BdE71Dce8cdc73aAB6C95905faD24
ERC1820 is already deployoed.
Using @superfluid-finance/js-sdk within a Truffle native environment.
                Truffle artifacts must be present.
Resolver address 0xE0cc76334405EE8b39213E620587d815967af39C
Superfluid.v1 address 0x3E14dC1b13c488a8d5D310918780c983bD5982E7
Superfluid does not need new deployment.
Governance address 0x11102d5aEf029A4B2c85a90aB1976a7b38CE574d
Superfluid logic code has changed
SuperfluidLogic.new: started
SuperfluidLogic.new: done, gas used 4412194, gas price 1 Gwei
Superfluid new logic code address 0x3DcFB72F360487C06Fd4c52BE5D97e67167CC7DF
ConstantFlowAgreementV1 logic code has changed
ConstantFlowAgreementV1.new: started
ConstantFlowAgreementV1.new: done, gas used 4069280, gas price 1 Gwei
New ConstantFlowAgreementV1 address 0x2756B3BC077eA9f24b550c84b486C8cEc408C08e
ConstantFlowAgreementV1 new logic code address 0x2756B3BC077eA9f24b550c84b486C8cEc408C08e
InstantDistributionAgreementV1 logic code has changed
InstantDistributionAgreementV1.new: started
InstantDistributionAgreementV1.new: done, gas used 5350958, gas price 1 Gwei
New InstantDistributionAgreementV1 address 0x946F8E5F7BAE2Ff6dFea0fc213328c96c0Ff145F
InstantDistributionAgreementV1 new logic code address 0x946F8E5F7BAE2Ff6dFea0fc213328c96c0Ff145F
SuperTokenFactory logic code has changed
SuperTokenFactoryHelper.new: started
SuperTokenFactoryHelper.new: done, gas used 4457134, gas price 1 Gwei
SuperTokenFactory.new: started
SuperTokenFactory.new: done, gas used 1031020, gas price 1 Gwei
SuperTokenFactory new logic code address 0xf545374a049314A7F6306e5B3282410E8C434225
Governance type: MultiSig
MultiSig address:  0x1EB3FAA360bF1f093F5A18d21f21f13D769d044A
MultiSig data 0x427942a40000000000000000000000003e14dc1b13c488a8d5d310918780c983bd5982e70000000000000000000000003dcfb72f360487c06fd4c52be5d97e67167cc7df0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000f545374a049314a7f6306e5b3282410e8c43422500000000000000000000000000000000000000000000000000000000000000020000000000000000000000002756b3bc077ea9f24b550c84b486c8cec408c08e000000000000000000000000946f8e5f7bae2ff6dfea0fc213328c96c0ff145f
multis.submitTransaction: started
multis.submitTransaction: done, gas used 282045, gas price 1 Gwei
======== Superfluid framework deployed ========

```

**Update SuperToken Logic**
```
$ for i in MATICx ETHx USDCx DAIx WBTCx;do GOVERNANCE_TYPE=MULTISIG RELEASE_VERSION=v1 npx truffle --network matic exec scripts/deploy-super-token.js : $i;done
```

**Confirmation**

Confirm all the transactions with sufficient gas limit.


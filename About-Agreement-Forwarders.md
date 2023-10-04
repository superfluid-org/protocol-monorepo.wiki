Agreement forwarders are contracts providing a simple and intuitive API for an agreement's functionality.  
They aren't part of the core protocol, but have privileged access through the [Trusted Forwarder](https://github.com/superfluid-finance/protocol-monorepo/wiki/About-Agreement-Forwarders) mechanism.

The agreement forwarder contracts are:
* [CFAv1Forwarder](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/utils/CFAv1Forwarder.sol)
* [IDAv1Forwarder](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/utils/IDAv1Forwarder.sol) (not yet deployed - note that IDA may become superseded by GDA)
* [GDAv1Forwarder](https://github.com/superfluid-finance/protocol-monorepo/blob/gda/packages/ethereum-contracts/contracts/utils/GDAv1Forwarder.sol) (the GDA is not yet finalized and deployed)

### Simplified API
This is what creating a flow looks like without the forwarder contract, using ethers.js:
```js
const cfaV1Type = ethers.utils.keccak256(
    ethers.utils.toUtf8Bytes("org.superfluid-finance.agreements.ConstantFlowAgreement.v1")
);
const cfaV1Addr = await host.getAgreementClass(cfaV1Type);
const res = await host.callAgreement(
    cfaV1Addr,
    cfaV1.interface.encodeFunctionData(
        "createFlow", [tokenAddr, receiverAddr, flowRate, "0x"],
    ),
    "0x"
);
```

With the [CFAv1Forwarder](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/utils/CFAv1Forwarder.sol), this could become:
```js
const res = await cfaFwd.setFlowrate(superTokenAddr, receiverAddr, flowrate);
```

### Explorer Readability
An added benefit of using agreement forwarders is improved transaction readability in Explorers.  
If the initial contract invoked by a transaction is verified, explorers usually show the method invoked and the arguments provided in the transaction detail page. [Example tx](https://gnosisscan.io/tx/0x6fd371675f6a0619a2df5cea46ccce7957b12e9c2cb1780092e9e7c957eb222d):
![image](https://github.com/superfluid-finance/protocol-monorepo/assets/5479136/3491f348-e1bd-46ef-90a6-6f325b90c3b6)

After clicking "Decode Input Data", this becomes:
![image](https://github.com/superfluid-finance/protocol-monorepo/assets/5479136/7170f5c5-9fc2-4496-8451-fc7c90699a55)

### Towards Token Centric API (TCI)
The API provided by agreement forwarders can also be considered a preview of a future _Token Centric API_, where all functionality is made available by the token contract itself, similar to how ERC20 contracts expose `transfer` for moving tokens.  
The forwarder contracts can't fully approximate such an API, instead they take the token address as first argument.  
If you're using the Solidity API from other Solidity contracts, you can instead use [SuperTokenV1Library](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/apps/SuperTokenV1Library.sol), this allows you to use the API as if it were part of the SuperToken interface itself (thanks to Solidity's [using for feature](https://docs.soliditylang.org/en/v0.8.21/contracts.html#using-for)).

### Deployments

You can find up to date agreement forwarder addresses for supported networks in [metadata/networks.json](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/metadata/networks.json).
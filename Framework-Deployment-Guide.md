# Deploy the Superfluid Protocol

**Prerequisites**: you need nodejs v16 and npm installed. 

Then follow this instructions:

1. Create an empty folder and start from there

```bash
mkdir superfluid-deployment && cd superfluid-deployment
```

2. Create a new npm project (this is not strictly necessary, but makes sure npm installs packages in this folder)
```bash
npm init -y
```

3. Install necessary dependencies

```bash
npm install @superfluid-finance/ethereum-contracts
npm install truffle
npm install @truffle/hdwallet-provider
npm install dotenv
```

4. Create a file `truffle-config.js` with the configuration you want.  
You may use a copy from the protocol repository:

```bash
wget https://raw.githubusercontent.com/superfluid-finance/protocol-monorepo/dev/packages/ethereum-contracts/truffle-config.js
```

5. Set the needed parameters for web3 provider (rpc) and account.  
If using the provided truffle-config.js, you can do so by creating a file `.env` with the relevant variables set. For reference, see [this template](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/.env.template).  
Additionally, you also need to set the following environment variables in your shell:
```bash
export RELEASE_VERSION=v1
```

6. Prepare and test the contract binaries:

```bash
cp -a node_modules/@superfluid-finance/ethereum-contracts/build .
```

Now you are ready to go!  
You may want to do a sanity check by inspecting a protocol already deployed, e.g. for Ethereum mainnet:

```bash
ETH_MAINNET_PROVIDER_URL=https://eth-rpc.gateway.pokt.network npx truffle exec --network eth-mainnet node_modules/@superfluid-finance/ethereum-contracts/scripts/info-print-contract-addresses.js : >(cat)
```

This should print the protocol v1 contract addresses of the Superfluid deployment on Ethereum.

Before going on with the actual deployment, make sure the deployer account has enough funds for the transaction fees.  
The deployment of the whole framework involves approximately 20 transactions of varying size. To get an idea: on a typical EVM chain, the overall gas consumed for a protocol deployment is currently approximately 20M gas. (Note that this value may not be comparable for all EVM chains, e.g. on Arbitrum the gas pricing differs considerably and values are typically more than an order of magnitude larger.)  
If you multiply that number with the gas price typical for your network of choice, you get an idea for the amount of native coins the deployer account needs to have. E.g. with a gas price of 10 Gwei, deployment would incur approximately 20e6\*10e9=2e17 wei in native coins (= 0.2 units).

Also make sure you're using an RPC node without tight rate limits. Public RPC nodes may start rejecting requests halfway through the deployment, making it fail.

7. Deploy superfluid framework (replace *<network>* with the name of the network you want to deploy to, e.g. with *optimism-kovan* or *arbitrum-one* or *avalanche-c*):

```bash
CREATE_NEW_RESOLVER=1 npx truffle exec --network <network> node_modules/@superfluid-finance/ethereum-contracts/scripts/deploy-framework.js
```

This will take a few minutes, depending on the speed of the network.  
(Note: If the process is interrupted, e.g. due to an RPC timeout, you should be able to resume by running the same command again, but with the flag `CREATE_NEW_RESOLVER=1` **not** set and an env var `RESOLVER_ADDRESS=0x...` set instead, the value being the newly deployed resolver address logged during the previous run. If the process failed before that step, meaning no resolver was deployed yet, run the initial command again.)

If the process succeeds, you should get output like this at the end:
```bash=
======== Superfluid framework deployed ========
=============== TEST ENVIRONMENT RESOLVER ======================
export RESOLVER_ADDRESS=0x...
```

Congratulations, you successfully deployed the framework!

8. Next you need to set the new resolver address in your environment (replace _0x..._ with the actual address shown in your deployment log) and do

```bash
export RESOLVER_ADDRESS=0x...
```

You need to always have this env variable set for further interaction with the newly deployed protocol - as long as this deployment isn't included in a distribution of the Superfluid SDK.

9. Deploy Native-Asset Super Token

In order to use the protocol, we need Super Tokens.  
Any ERC20 token on the network can be wrapped into a Super Token (see [Super Token Classification](https://github.com/superfluid-finance/protocol-monorepo/wiki/About-Super-Token-Classification), [deployment instructions](https://github.com/superfluid-finance/protocol-monorepo/wiki/Super-Token-Deployment-Guide)) anytime later.  

The native asset of the chain (e.g. ETH on Ethereum and its L2's) requires a different Super Token contract. In order to deploy it, do

```bash
# optional: provide native token symbol via ENV var if not yet known the the framework
# export NATIVE_TOKEN_SYMBOL="XYZ"
npx truffle exec --network <network> node_modules/@superfluid-finance/ethereum-contracts/scripts/deploy-super-token.js : 0x0000000000000000000000000000000000000000
```

10. Hand over protocol governance to the community

After deployment, the protocol governance initially belongs to the deployer contract. In order to hand it over, do

```bash
npx truffle exec --network <network> node_modules/@superfluid-finance/ethereum-contracts/scripts/gov-transfer-framework-ownership.js : 0xCcA090FD60d405a10b786559933daEEc4e2053Af 0xCcA090FD60d405a10b786559933daEEc4e2053Af
```
This transfers admin privileges for protocol governance and the resolver contract to a handover account which will then forward them to network specific accounts managed by the community.  

That’s it, the protocol is deployed and ready to be used.


**Thank you!**
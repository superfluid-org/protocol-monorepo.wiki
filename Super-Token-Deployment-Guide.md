# Deploy Super Tokens

From a protocol perspective, there are 2 types of Super Tokens:
* Generic ERC20 Wrapper Super Tokens
* Custom Super Tokens

Deployment of a generic ERC20 Wrapper can be done with a single contract call to [SuperTokenFactory.createERC20Wrapper()](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/superfluid/SuperTokenFactory.sol#L86).  
This deploys a new [UUPSProxy](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/upgradability/UUPSProxy.sol) contract for the token and sets its implementation address to the canonical [SuperToken logic contract](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/superfluid/SuperToken.sol).

The deployment process for a Custom Super Token depends on the type of customization.  
Two notable implementations currently in use are [PureSuperToken](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/tokens/PureSuperToken.sol) and [SETH](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/tokens/SETH.sol). They contain some logic in the proxy contract itself.  
After deploying such a customized proxy contract, it can be wired to the canonical SuperToken logic by calling [SuperTokenFactory.initializedCustomSuperToken()](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/superfluid/SuperTokenFactory.sol#L140).

For a more comprehensive explanation, refer to the [Super Token docs](https://docs.superfluid.finance/superfluid/protocol-developers/guides/super-tokens).

Depending on the token you want to deploy and the tools you prefer, there's several **deploy options** to choose from:

### Standalone Dapp

In [ethereum-contracts/utils](https://github.com/superfluid-finance/protocol-monorepo/tree/dev/packages/ethereum-contracts/utils), you can find a simple Dapp for deploying ER20 Wrapper Super Tokens.  
Check out the repository, go to that directory and do as instructed in the README.

### Explorer

For most protocol deployments, there's an Explorer which allows to interact with verified contracts through through a connected wallet.  
Check the [Networks Directory](https://docs.superfluid.finance/superfluid/networks/networks) for Explorer links to the contracts. More detailed instructions can be found [here](https://docs.superfluid.finance/superfluid/protocol-developers/guides/super-tokens#create-token-from-block-explorer).

### Provided scripts

In [ethereum-contracts/scripts](https://github.com/superfluid-finance/protocol-monorepo/tree/dev/packages/ethereum-contracts/scripts), you can find scripts facilitating the deployment of Super Tokens. Those are especially helpful for deploying Custom Super Tokens.  
E.g. in order to deploy a Pure Super Token, you can use the script [deploy-unlisted-pure-super-token.js](https://github.com/superfluid-finance/protocol-monorepo/tree/dev/packages/ethereum-contracts/scripts/deploy-unlisted-pure-super-token.js).  
First, set up a local instance of the protocol repository (if not yet the case):
```bash
git clone https://github.com/superfluid-finance/protocol-monorepo/
yarn install && yarn build
cd packages/ethereum-contracts
cp .env.template .env
​
# edit .env file and set a mnemonic and rpc endpoint for the network you want to deploy to
```
Then you can run the deploy script like this:
```bash
RELEASE_VERSION=v1 npx truffle --network kovan exec scripts/deploy-unlisted-pure-super-token.js : "My Super Token" "MST" 1000
```

Note that some of the deploy scripts will also try to _list_ the newly deployed token in a Resolver contract.  
This will fail if msg.sender doesn't have permission to write to that Resolver contract.

### Console or custom script

You can directly interact with the protocol contracts from a web3 console (e.g. truffle or hardhat), using the aforementioned Super Token Factory.  
For a more complex process (usually Custom Super Token) and/or repeatability, you may also write a custom script. See [ethereum-contracts/scripts](https://github.com/superfluid-finance/protocol-monorepo/tree/dev/packages/ethereum-contracts/scripts) for a reference.

## What next?

Once a Super Token is deployed, it can immediately be used on the protocol level.  
In order to also interact with it through the [Superfluid Dashboard](https://app.superfluid.finance/), it needs to be _listed_, see [Super Token Listing Guide](https://github.com/superfluid-finance/protocol-monorepo/wiki/Super-Token-Listing-Guide).
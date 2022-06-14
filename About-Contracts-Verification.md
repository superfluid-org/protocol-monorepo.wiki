Contracts verification is an important step for the deployment of EVMv1 smart contracts. The goals of the production pipeline of the contracts verification are:

1. Automated verification after each smart contracts deployment.
2. Reproducible verification process locally as a developer.
3. Support major block explorer solutions.
4. Keep the pipeline lean.

# Production Pipeline

- It uses [truffle-plugin-verify](https://github.com/rkalis/truffle-plugin-verify).
- Scripts:
  - [info-print-contract-addresses.js](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/scripts/info-print-contract-addresses.js)
  - [etherscan-verify-framework.sh](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/packages/ethereum-contracts/tasks/etherscan-verify-framework.sh)
  - code snippets:
    ```sh
    cd packages/ethereum-contracts
    npx truffle exec --network ${{ matrix.network }} scripts/info-print-contract-addresses.js : addresses.vars
    source addresses.vars
    source tasks/etherscan-verify-framework.sh ${{ matrix.network }}
    ```
- Workflows integrated with the pipeline:
  - [handler.deploy-to-testnets.yml](https://github.com/superfluid-finance/protocol-monorepo/blob/dev/.github/workflows/handler.deploy-to-testnets.yml)
- Supported systems:
  - Etherscan and its cousins.
- Supported networks:
  - _:ethereum:_
  - https://goerli.etherscan.io/
  - https://rinkeby.etherscan.io/
  - https://ropsten.etherscan.io/
  - https://kovan.etherscan.io/
  - _:polygon:_
  - https://mumbai.polygonscan.com/
  - https://polygonscan.com/
  - _:arbitrum:_
  - https://testnet.arbiscan.io/
  - https://arbiscan.io/
  - _:optimism:_
  - https://kovan-optimistic.etherscan.io/
  - https://optimistic.etherscan.io/
  - _:avalanche:_
  - https://testnet.snowtrace.io/
  - https://snowtrace.io/
- Unsupported:
  - xdai/gnosis chain in general, due to lack of sourcify/blockscout integration.
  - https://avascan.info/, lack of tooling.

# Security Considerations

- Verifiability
  - Solidity compiler generates [contract metadata](https://docs.soliditylang.org/en/latest/metadata.html) and the contract bytecode contains the hash.
- Availability
  - Sourcify seems doing a better job thinking about this problem from the beginning (? reference).
  - Some etherscan-flavor scanners publish the "swarm sources", e.g. https://snowtrace.io/address/0x60377C7016E4cdB03C87EF474896C11cB560752C#code.

# Bugs & Future Works

- create additional workflow for manual contracts verification (convenient for mainnet)
- Arbitrum verificaiton of SuperToken logic contract.
- [xdai blockscount code verification automation #319](https://github.com/superfluid-finance/protocol-monorepo/issues/319)
- [Use proxy verification feature of truffle-plugin-verify #620](https://github.com/superfluid-finance/protocol-monorepo/issues/620)
- Investigate of upgrading to hardhat and its plugin as new pipeline.
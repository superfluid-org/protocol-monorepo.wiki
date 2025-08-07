## About

[SimpleACL](https://github.com/superfluid-org/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/utils/SimpleACL.sol) is a simple, immutable, stateful contract which can be used for various purposes requiring ACL-like semantics.  

The initial motivation was the need for a lightweight mechanism for [Super App Registration](https://github.com/superfluid-org/protocol-monorepo/wiki/Super-App-White-listing-Guide#permissioned-app-registration) which does require governance action.

SimpleACL implements [IAccessControl](https://docs.openzeppelin.com/contracts/5.x/api/access#IAccessControl).  
Its address can be retrieved from the host contract with [getSimpleACL()](https://github.com/superfluid-org/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/interfaces/superfluid/ISuperfluid.sol#L672).

Currently the following roles are defined:
- `ACL_SUPERAPP_REGISTRATION_ROLE`: (admin: github-agent account) for allowlisting Super App deployers.
- `ACL_POOL_CONNECT_EXCLUSIVE_ROLE`: (admin: GDA contract) for denylisting autoconnect permission via [setConnectPermission()](https://github.com/superfluid-org/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/interfaces/agreements/gdav1/IGeneralDistributionAgreementV1.sol#L232).

SimpleACL is not yet indexed by the Superfluid subgraph. In order to check its state, you can issue log queries to an RPC or use a generic indexer like an explorer.
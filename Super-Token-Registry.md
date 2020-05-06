The [[super token]] registry provides a contract factory, access control and limited governance for the super tokens.

Contract Factory
================

ERC20 Wrapper
-------------

The factory uses [proxy patterns](https://blog.openzeppelin.com/proxy-patterns/) to create new super tokens.

[EIP-1167](https://eips.ethereum.org/EIPS/eip-1167) provides a minimal proxy contract code that can exist on Ethereum.

The logic contract the proxy uses are managed by the limited governance process.

Native Super Token
------------------

List of common token logic contracts:

Why would you do that??

- Making upgradable token creation process simpler
- 

Who Can Create
--------------

...

Access Control
==============

Unlike [ERC20.approve](https://eips.ethereum.org/EIPS/eip-20) approach, the access control of super token is more than allowance for transfer, more granular and cross assets.

Users should be able to delegate these power to any [[UX contract]]:

- to upgrade tokens on behalf the user,
- to create new flow agreement on behalf the user, analogous to `ERC20.approve`,
- to exchange tokens using a pre-selected DEX.

Governance
==========

Superfluid protocol is a living and evolving protocol, a governance needs to be in place to fix existing functionality or add functionality to the protocol.

The governance is implemented in the super token registry, and it should keep limited power as a goal in its design. And the governance power is in turn delegated through an admin account, which may be further secured via multi-sig wallet such as [Gnosis Safe](https://gnosis-safe.io/app/).

Upgradability
-------------

[EIP-1822](https://eips.ethereum.org/EIPS/eip-1822) provides a universal upgradeable proxy standard that makes the proxy contract widely recognizable by tools such as [etherscan.ioi](https://etherscan.io/).

In order to limit the power of super token registry admin, a time delay is used in order to provide a grace period for the public scrutiny of the changes being introduced.

There are two types of contracts that are subject to upgrade:

* super token registry contract,
* super token logic contract.

Authorized Super Agreements
---------------------------

[[Super agreement]] controls how the value flowing between users. It is vital to ensure they are implemented with:

- [[balanced account|Super Agreement#balanced account]],
- [[scalability|Super Agreement#scalability]]
- [[solvency mechanism|Super Agreement#solvency]],
- free of security bugs.

Hence only a white-listed class of super agreement is allowed to be settled between users in the protocol.

This list is subject to the governance process too, and a time delay is also required for any changes to be introduced.

Voting
------

On-chain voting is out of the question without a governance token. The protocol uses admin whose power is conferred with a time delay. The off-chain process of how the decision can be found [[here|Governance Process]].

Emergency Power
---------------

It is still an [[open discussion|Discussion: Governance Emergency Power]] as to if there is a emergency button without time delay and how is that going to happen.
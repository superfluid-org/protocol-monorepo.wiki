Overview
========

Super token is a ERC20-compatible token implementation that supports wrapping existing ERC20-token or being natively a super token. Its precise classification can be found [[here | About Super Token Classification]]. Super token has super powers that are enabled through various [[agreements|About Agreement Framework]].

Implementation Guide
====================

Relevant Smart Contracts
------------------------

- `contracts/superfluid/SuperfluidToken.sol`: this is an abstract contract that is independent of the actual token standards (such as ERC20, ERC777, ...), and it provides all the necessary "Super Token" features
- `contracts/superfluid/SuperToken.sol`: this logic contract includes the `SuperfluidToken`, and implements the ERC20 and some ERC777 (see [[About ERC-777]]) interfaces.
- `contracts/superfluid/SuperTokenFactory.sol`: this factory provides different ways one instantiate a new "Super Token".

History
-------

- The initial scaffolding of the Super Token is a copy of OpenZeppelin ERC-777. Afterwards, the balanceOf function was modified to be able to calculate [real time balance](About-Real-Time-Balance).
  - Why ERC-777? At the time it seemed a good idea.

Futher Topics
=============

* [[About Super Token Classification]]
* [[About ERC-777]]
* [[About Custom Super Token]]
* [[About Real-time Balance]]
* Wrapped Super Token
  * [[About Upgrade/Downgrade of Wrapped Super Token]]
  * [[About Yield Backend of Wrapped Super Token]]

References
==========

* Superfluid public doc about Super Token: https://docs.superfluid.finance/superfluid/protocol-overview/in-depth-overview/super-tokens

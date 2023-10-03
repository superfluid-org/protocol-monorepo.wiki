Overview
========

Superfluid host contract (Superfluid.sol) is the central contract that provides the following functionalities to the Super Tokens:

- [[Agreement Framework|About Agreement Framework]] - to provide rich payment primitives.
- [[Super Token Factory|About Super Token Factory]] - to provide templates for creating both ERC-20 wrapper or custom super tokens.
- [[Super App Registry|About App Registry]] - to provide on-chain automation for composing payment primitives.
- [[Batch Calls|About Batch Call]] - a bespoke framework for batching operations for Super Tokens.
- [[Call Proxies|About Call Proxies]] - a cross-contract messaging mechanism to glue everything together.

Click into their pages to dive into each topic.

Other Topics
============

About Time Keeping
------------------

`Superfluid.getNow()` always returns `block.timestamp`. It leaves the future possibility that the time can be paused or dilated in certain situations.
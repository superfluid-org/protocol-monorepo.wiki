Overview
========

GDA (General Distribution Agreement) generalizes the [[Instant Distribution Agreement]] by offering many-to-many constant flow distribution in addition to the one-to-many instant distribution.

GDA is implemented using the [[Superfluid agreement framework|About Agreement Framework]], however it does not currently provide [[#Lack-of Callback Support]] unlike the IDA.

Major Design Choices
====================

## Code base Style

Usage of Semantic Money Library (Limited Functional Programming)
----------------------------------------------------------------

(miao)

Code Structure
--------------

(vincent)

## Superfluid Pool

(vincent)

Separation of Superfluid Pool
-----------------------------

(Comparing to IDA's embedded index design)

Many-to-many Distribution Support
---------------------------------

Superfluid Pool is Token-Specific
---------------------------------

Lack-of Cascading Superfluid Pool Support
-----------------------------------------

Edge case:

- Generally, there exist a nanny-rule that one cannot update units of pool A for another existing pool. However, one can still create some units of pool A for pool B before the pool B is created.

## Solvency Mechanism

Lack-of [[3P|About 3P]] Support
--------------------------------

## Misc

Adjustment Flow
---------------

(miao)

Lack-of Callback Support
------------------------

(miao)

References
==========

- In-depth overview in [Superfluid developer docs](https://docs.superfluid.finance/superfluid/developers/constant-flow-agreement-cfa/money-streaming-1).
- Presentation: [Make Frictionless Money](https://github.com/superfluid-finance/protocol-monorepo/wiki/Presentation-make-frictionless-money#make-frictionless-money), see [Streaming 1toN](https://github.com/superfluid-finance/protocol-monorepo/wiki/Presentation-make-frictionless-money#streaming-1ton)
- [Community GDA Presentation](https://youtu.be/1ioK6WVAYQA?feature=shared&t=1266)
- Superfluid GDA Internal Review (YouTube videos):
  - [Superfluid GDA Internal Review Session #1](https://www.youtube.com/watch?v=8JuvByBHeNw)
  - [Superfluid GDA Internal Review Session #2](https://www.youtube.com/watch?v=7cjwLpsQ2OE)
  - [Superfluid GDA Internal Review Session #3](https://www.youtube.com/watch?v=KKS1SjlF7yg)
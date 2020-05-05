_Superfluid Agreement_ (aka. _Super Agreement_) is a type of [smart contract](https://en.wikipedia.org/wiki/Smart_contract) transferring value between accounts using formulas instead of in fixed amount. Once the agreement is settled, the are linked together whose value can move around in real-time and always netted, without additional settlement. This type of settlement is also called _Superfluid Settlement_.

This can be [implemented](#implementations) on any database based backend, or on some [DLT](https://en.wikipedia.org/wiki/Distributed_ledger) with certain degree of smart contract support. The major challenges in implementing super agreement are [scalability](#scalability) and [solvency](#solvency).

Balanced Accounts
=================

In ledger account based transfers, balances move between the accounts as events. But super agreement transfers balances between the accounts as a continuous flow by using some formula.

When using ledger account method, sender and receiver have their own ledger accounts and the balance changes in their accounts should net to zero. Similarly, the netting of the balances calculated by formula using super agreement should always be zero at any given time.

In order to be called a super agreement, it must satisfy:

**Super Agreement Requirement - Balanced Account (`f` function)**

<pre>
For each new agreement, there are always two sides using the same asset(s) balance function <b>f</b> that can net them to zero balance(s) always:

Agreement A between X and Y: f(x<sub>A</sub>, t) + f(y<sub>A</sub>, t) = Net Zero
Agreement B between X and Z: f(x<sub>B</sub>, t) + f(z<sub>B</sub>, t) = Net Zero
</pre>


Scalability
===========

For each class of super agreement, an account may settle these agreements with any number of other accounts.

And for each account, there is also a balance calculated per each class of super agreement, known as a real-time balance.

To solve the scalability problem of calculating the real-time balances, both time complexity and storage complexity of the implementation need to be considered.

Time Complexity
---------------

To calculate real-time balances, the naive implementation could simply aggregate from all the agreements, but it would be linear in time complexity.

There exists a subset of super agreement that can be implemented to have real-time balances that is calculated with constant time complexity. They are called [[scalable super agreements]], and they must satisfy:

**Scalable Super Agreement Requirement - Composable State (`g` function)**

<pre>
For each side, the previous state can always be settled using a function <b>g</b> to create a new correct state.

Given that the state before agreement A of X is X<sub>0</sub>, then we have:

f(X<sub>0</sub>, t) = &sum;<sub>i &isin; Agreements excluding A</sub> f(x<sub>i</sub>, t)

Settle the new agreement A to create new state X1 for X:

g(X<sub>0</sub>, x<sub>A</sub>) => X<sub>1</sub>

As a result, X<sub>1</sub> should also satisfy this equation to be correct:

f(X<sub>1</sub>, t) = &sum;<sub>i &isin; Agreements including A</sub> f(x<sub>i</sub>, t)
</pre>

Storage Complexity
------------------

In general, parameters of all agreements need to be stored, in order to facilitate agreement closing.

It is also known that on some DLT platforms, storage space can be costly. The technique of using [Merkle tree](https://en.wikipedia.org/wiki/Merkle_tree) to split the storage of actual parameters off the DLT could be employed. This way the storage complexity on the DLT platform itself can become constant.

Solvency
========

Solvency Mechanism
------------------

While value moving in real-time, however over time some account may run out of liquidity, it is important that super agreement should allow any agents to liquidate insolvent agreement.

Further more, in order to ensure the solvency, certain mechanism have to be built into the super agreement smart contracts in order to incentivize the agents to liquidate insolvent agreements. Here are the [[current proposals|Discussion: Solvency Mechanism Proposals]].

Implementations
===============

Ethereum
--------

The first implementation of Super Agreement are smart contracts on Ethereum. Ethereum is a settlement solution with smart contract support and a global reach that doesn't have access barrier, a global reach and a increasing number of assets circulating on its network.

The smart contracts is written in [solidity](https://solidity.readthedocs.io/en/v0.6.6/).

The development framework is using [truffle](https://www.trufflesuite.com/), using which the test suite written in JavaScript.

Other DLTs
----------

Here is a non exhaustive list of DLT platforms that could implement super agreement:

* ...

Non DLT
-------

It is possible to implement super agreement on database based backend. While the scalability challenge is still present, it does provide more throughput comparing to DLTs. However as of now, there is no such settlement network with global reach that has open access, making it impractical to build super agreement for [[open finance]].
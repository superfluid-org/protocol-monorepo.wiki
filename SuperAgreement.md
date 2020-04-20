_Superfluid Agreement_ (aka. _SuperAgreement_) is a type of [smart contract](https://en.wikipedia.org/wiki/Smart_contract) transferring value between accounts using formulas instead of in fixed amount. Once the agreement is settled, the values of accounts are linked together whose value can move around in real-time and always netted, without additional settlement. This type of settlement is also called _Superfluid Settlement_. It can be implemented on any centralized database based backend, or on some [DLT](https://en.wikipedia.org/wiki/Distributed_ledger) with certain degree of smart contract support.

Scalability
===========

For each class of SuperAgreement, an account may settle agreements with any number of other account.

And for each account, there is also a account balance calculated per each class of SuperAgreement, known as real-time balance.

Time Complexity
---------------

To calculate real-time balances, the naive implementation could simply aggregate from all the agreements, but it would be linear in time complexity.

### Scalable SuperAgreements

There exits a subset of SuperAgreement that can be implement to have real-time balances that is calculated with constant time complexity. They have to satisfy two requirements:

**Requirement 1**

<pre>
For each new agreement, there are always two sides using the same asset(s) balance function <b>f</b> that can net them to zero balance(s) always:

Agreement A between X and Y: f(x<sub>A</sub>, t) + f(y<sub>A</sub>, t) = Net Zero
Agreement B between X and Z: f(x<sub>B</sub>, t) + f(z<sub>B</sub>, t) = Net Zero
</pre>

**Requirement 2**

<pre>
For each side, the previous state can always be settled using a function <b>g</b> to create a new correct state.

Given that the state before agreement A of X is X<sub>0</sub>, then we have:

f(X<sub>0</sub>, t) = &sum;<sub>i &isin; Agreements excluding A</sub> f(x<sub>i</sub>, t)

Settle the new agreement A to create new state X1 for X:

g(X<sub>0</sub>, x<sub>A</sub>) => X<sub>1</sub>

As a result, X<sub>1</sub> should also satisfy this equation to be correct:

f(X<sub>1</sub>, t) = &sum;<sub>i &isin; Agreements including A</sub> f(x<sub>i</sub>, t)
</pre>

These are the are also called Scalable SuperAgreements, the notable ones are:

* [FlowAgreement](FlowAgreement) - moving value from one to another linearly over time.
* [BondAgreement](BondAgreement) - making one's asset become other's liability, with optional interest flows.
* [IndexAgreement](IndexAgreement) - Accrue value in one account subtracted from another, with amount linked to a index calculated by another contract.

Storage Complexity
------------------

In general, parameters of all agreements need to be stored, in order to facilitate agreement closing.

It is also known that on some DLT platforms, storage space can be costly. The technique of using [Merkle tree](https://en.wikipedia.org/wiki/Merkle_tree) to split the storage of actual parameters off DLT could be employed. This way the storage complexity on DTL platform itself can become constant.

Solvency
========

While value moving in real-time, however over time some account may run out of liquidity, it is important that the SuperAgreement should allow third-party liquidation of insolvent agreement.

More on this topic, read [Solvency Infrastructure](SolvencyInfrastructure).

Ethereum
========

The first implementation of the SuperAgreement uses Ethereum.

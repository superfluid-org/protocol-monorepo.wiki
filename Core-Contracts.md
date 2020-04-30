Currently there are two ways to provide [[real-time finance]] capabilities to assets:

* [[Smart Account|Core Contracts#smart-account]]
* [[Smart Token|Core Contracts#smart-token]]

Smart Token
===========

Tokens that are [ERC20](https://eips.ethereum.org/EIPS/eip-20) compliant while with additional functions for real-time capabilities are called smart tokens.

In order to support existing ERC20 tokens, [[super token]] upgrades them with real-time capabilities. To do that, [[super token registry]] can either wrap existing ERC20 tokens into [[super token]], or issue new super token.

The advantage of this approach is to allow users to keep using their existing wallet solutions and interact with real-time finance through ERC20 interface. The downside is that there will exist two different token interface for the same underlying token.

Smart Account
=============

Smart account is an account with smart contracts managing users tokens.

The advantage of this approach is that once token is transferred to the smart account, there is no more "upgrade" process needed. The disadvantage is that the user is required to change his wallet solution.

A notable example is [Instadapp DSA](https://blog.instadapp.io/dsa-launch/).
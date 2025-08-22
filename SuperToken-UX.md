Super Token UX Features
=======================

## ERC20.approve

## ERC777.send

Production use cases:

- TOGA
- streme.fun

## CFA ACL

Production use cases:

- Vesting scheduler
- SPR campaign system

## batchCall

Integration methods in front-end:

- sdk-core has specific support; though, the SDK is being deprecated.
- When using viem, people must construct batch call operations manually.

## forwardBatchCall

Whitelisted forwarders:

- CFAForwarder
- GDAForwarder
- MacroForwarder
- Biconomy forwarders (to be removed)

Super Token Upgrade UX Flow
===========================

## ERC20.approve($token) + SuperToken.upgrade

In production:

- Upgrade flow in app.superfluid.org

## Super Upgrader

(Not shipped.)

## ERC20.approve($marco) + MacroForwarder.runMacro

## Permit2 & Forwarderlet

EIP-7702
========

- https://dune.com/wintermute_research/eip7702
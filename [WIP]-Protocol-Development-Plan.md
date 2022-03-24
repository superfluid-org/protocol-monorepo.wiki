EVM Superfluid Protocol V1
==========================

## Goals

- Security: additional code reviews and auditing.
- LTS (Long-Term Support): consolidated code base that is future-proof for at least 2 years of support.
- Minimum additional features: 3Ps rule, minimum deposit, stream-close ACL in CFA, Token-centric API design.

## Core

**Must**

* [x] Migrate to solidity 0.8, and make superfluid interface files compatible with solidity >= 0.7.
* [x] 3Ps liquidation rule.
* [ ] Stream-close ACL support in CFA.
* [ ] Minimum deposit. (WIP, currently in experimental phase)
* [ ] Token-centric API design.

**Tech Debt**

* [ ] Migrate to hardhat as the TDD environment.
* [ ] Refactor: Split storage details out of CFA and IDA.
* [ ] Testing: Test data visualization tool.

**Technical Challenges. Needs Investigation**

* Improve upgrade dependencies of superfluid logic contracts.
* batchCall EIP-712 transactions.
* As part of token-centric migration, check the possibility of `delegateCall` to CFA/IDA
* Estimate-able buffer.

## Peripherals

* Custom token wizard.
  * Independent custom super token code base.
* Improved token listing process: multisig approval vs. github pull-request process.
* Stream liquidation helper public http endpoint.

Superfluid Protocol Technical Report
====================================

## Goals

* A specification written in haskell that:
  * Formalizes the concepts of Superfluid Money.
  * Formalizes the known Superfluid agreements: TBA, CFA, GDA.
  * Formalizes various accounting models: UTXO vs AccountToken.
  * Formalizes various solvency models: BufferBasedSolvency (BBS), TimeSyncSolvency (TSS).
  * Formalizes composability models: callback vs state-syncing.
  * Provides a solid platform for fast iteration of experimental concepts, especially agreements (FSA, etc.).
  * By being not opinionated in design decisions in the specification, it increases the reach of Superfluid protocol sphere and invite
    different implementation groups into the discussion and advances the development of the philosophy behind the Superfluid Protocol.
  * By using haskell, the specification is lean, and focused on logic instead of implementation details.

* Development guide for EVM Superfluid Protocol V2.
* An EIP for EVM Superfluid Protocol V2.

EVM Superfluid Protocol V2
==========================

## Architecture Choices

* Token-centric interface.
* Functional agreements.
* Functional super apps.

## Development Tooling Overview

* solidity >= 0.8
* hardhat as development framework:
  * compilation
  * functional requirement testing
  * fuzzing testing (?)
  * scripts
  * deployment
  * local debugging (console log, interactive debugging, etc.)
  * live debugging (forking)
  * profiling (gas usage, code size)
  * coverage testing (sol-colverage plugin)
  * contract verification
* dapptools
  * seth as a nice command line utilities
  * fuzzing testing
  * symbolic/concolic execution assisted testing (?)
* Echidna
  * fuzzing test
* foundry
  * ...
* brownie
  * no one else likes, only vitalik :/
* Other security tools:
  * Slither
  * Mythril
  * Ref: https://github.com/crytic/awesome-ethereum-security

## Functional Testing Strategy

https://drive.google.com/file/d/1g-WZsUwj8lWxCRxH4b1sOKfuz2Fms_-4/view?usp=sharing

## Fuzzing Testing

* Echidna
* dapptool
* hardhat?

## Formal Verification

Need to evaluate these symbolic execution solutions:

With support:

* certora
* trailofbits/manticore

Self-service:

* dapptool hevm
* KEVM

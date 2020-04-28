The Superfluid Protocol is a collection of Ethereum smart Contracts for building rails for real-time finance.

They center piece of the protocol is [SuperAgreement](SuperAgreement), a scalable pattern for
building real-time finance applications.

Main Contracts
==============

* [SuperTokenRegistry](SuperTokenRegistry)
* [SuperToken](SuperToken)
* [FlowAgreement](FlowAgreement)
* [SuperMaster](SuperMaster)

Development Processes
=====================

Branch Policy
-------------

* Master branch is protected, and only pull request with reviewers and CI passing can be merged.
* Master branch only allows linear history, with rebase only and merging is not allowed.
* One should create new branch for new feature development and bug fixes, and they should always have a issue number in their name: `FEATURE-10-token-downgrade` or `BUG-11-fix-amount-leakage`.
* All PR branches will be automatically deleted after the PR is accepted.

Lint
----

[solhint](https://protofire.github.io/solhint/) is used for linting solidity code.

[eslint](https://eslint.org/) is used for linting JS code.

TODOs
=====

- [ ] [Token Downgrade](https://github.com/superfluid-finance/superfluid-protocol/issues/6)
- [ ] SuperToken registry
- [ ] SuperToken storage layout review
- [ ] SuperToken access control and TokenRegistry.permit
- [ ] Solvency Mechanism
- [ ] Superfluid Conciege: enable auto-add feature
- [ ] Superfluid Conciege: enable auto-exchange feature
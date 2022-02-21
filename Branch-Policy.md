The branch rules setup using github are to ensure the code quality, release cycles and security of the monorepo packages.

# Feature Branch

Any branches other than `dev` and `release-*` are considered feature branches, and there is no merge requirements to them.

**CI**

`ci.feature.yml`
  - All feature branches push would trigger build and tests.
  - To skip the workflow, include ["[skip ci]"](https://github.blog/changelog/2021-02-08-github-actions-skip-pull-request-and-push-workflows-with-skip-ci/) in the commit message.

**CD: Pull Request Builds**

`cd.feature.create-pr-artifact.yml`
  - Any feature branch that have an active pull request update will trigger the creation of PR packages.
  - `handler.publish-release-packages.yml` does the actual job of publishing them to the _github package registry_.

# Dev Branch

**Merge Requirements**

To merge to the `dev` branch:

- Approvals from relevant code owners are required.
- Feature branch CI passes.

**CI/CD**

`ci.canary.yml`

- Build and test essential packages: `ethereum-contracts`, `js-sdk`, `sdk-core`, `sdk-redux`.
- Coverage test of `ethereum-contracts`.
- Coverage test of `sdk-core`.
- Publish packages as "canary" packages (npm package tag "dev") to both _github package registry_ and _npmjs registry_.
- Deploy and upgrade goerli testnet with protocol release version "test".

# Release Branches

**Merge Requirements**

- Only designated release managers can push the the branch.
- Require signed commits.
- Approvals from relevant code owners are required.
- Dev branch CD "Publish canary pakcages to registries" must pass, this imply that release branch should sync with "dev" branch.

**Relese Branches**

* **release-ethereum-contracts-stable**
  * Detect new version required for `@superfluid-finance/ethereum-contracts@latest` package.
  * CD Workflow: `cd.ethereum-contracts-stable.create-release-drafts.yml`

* **release-sdk-core-stable**
  * Detect new version required for `@superfluid-finance/sdk-core@latest` package.
  * CD Workflow: `cd.sdk-core-stable.create-release-drafts.yml`

* **release-sdk-redux-stable**
  * Detect new version required for `@superfluid-finance/sdk-redux@latest` package.
  * CD Workflow: `cd.sdk-redux-stable.create-release-drafts.yml`

* **release-js-sdk-stable**
  * Detect new version required for `@superfluid-finance/js-sdk@latest` package.
  * CD Workflow: `cd.js-sdk-stable.create-release-drafts.yml`

* **release-js-sdk-lts-v0.6**
  * Detect new version required for `@superfluid-finance/js-sdk@v0.6` npm packages.
  * CD Workflow: `cd.js-sdk-lts-v0_6.create-release-drafts.yml`

* **release-subgraph-v1**
  * No workflow yet for subgraph v1.

**CD Workflow: Publish Packages**

- Once release drafts created by above steps are published, `handler.publish-release-packages.yml` is triggered.

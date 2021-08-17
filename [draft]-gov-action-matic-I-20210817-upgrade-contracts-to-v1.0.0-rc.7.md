
# Execution Logs

## Upgrade framework contracts

* Github Workflow "Run Ethereum Contracts Script":
  - Params:
    - branch: improve_admin_scripts (8b11463439af6a58c4029e1772859b5c583cd9b6)
    - protocol release version: v1
    - network: matic
    - admin type: MULTISIG
    - script: scripts/deploy-framework.js
    - environments: `NO_NEW_GOVERNANCE=1`
  - Run log: https://github.com/superfluid-finance/protocol-monorepo/actions/runs/1140181138
* Protocol Admin MultiSig Transaction ID: 72

## Upgrade Token Logic

* Token List:
  - MATICx: 0x3aD736904E9e65189c3000c7DD2c8AC8bB7cD4e3
  - DAIx: 0x1305F6B6Df9Dc47159D12Eb7aC2804d4A33173c2
  - USDCx: 0xCAa7349CEA390F89641fe306D93591f87595dc1F
  - ETHx: 0x27e1e4E6BC79D93032abef01025811B7E4727e85
* Github Workflow "Run Ethereum Contracts Script":
  - Params:
    - branch: improve_admin_scripts (a49df230acd65d905d23b4f8e41e0ac687a34eea)
    - protocol release version: v1
    - network: matic
    - admin type: MULTISIG
    - script name: scripts/upgrade-super-token-logic.js
    - script parameters: `: 0x3aD736904E9e65189c3000c7DD2c8AC8bB7cD4e3 0x1305F6B6Df9Dc47159D12Eb7aC2804d4A33173c2 0xCAa7349CEA390F89641fe306D93591f87595dc1F 0x27e1e4E6BC79D93032abef01025811B7E4727e85`
  - Run log: https://github.com/superfluid-finance/protocol-monorepo/actions/runs/1140401208
* Protocol Admin MultiSig Transaction ID: 73,74,75,76



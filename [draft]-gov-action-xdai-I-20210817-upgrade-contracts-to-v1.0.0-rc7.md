# Execution Logs

## Upgrade framework contracts

* Github Workflow "Run Ethereum Contracts Script":
  - Params:
    - branch: improve_admin_scripts (a49df230acd65d905d23b4f8e41e0ac687a34eea)
    - protocol release version: v1
    - network: xdai
    - admin type: MULTISIG
    - script: scripts/deploy-framework.js
    - environments: NO_NEW_GOVERNANCE=1
  - run log: https://github.com/superfluid-finance/protocol-monorepo/actions/runs/1140567307
* Protocol Admin MultiSig Transaction ID: 41

## Upgrade Token Logic

* Token List:
  - xDAIx: 0x59988e47A3503AaFaA0368b9deF095c818Fdca01
  - ETHx: 0x9757d68A4273635c69D93B84ee3cdac2304DD467
* Github Workflow "Run Ethereum Contracts Script":
  - Params:
    - branch: improve_admin_scripts (a49df230acd65d905d23b4f8e41e0ac687a34eea)
    - protocol release version: v1
    - network: xdai
    - admin type: MULTISIG
    - script name: scripts/upgrade-super-token-logic.js
    - script parameters: `: 0x59988e47A3503AaFaA0368b9deF095c818Fdca01 0x9757d68A4273635c69D93B84ee3cdac2304DD467`
  - Run log: https://github.com/superfluid-finance/protocol-monorepo/actions/runs/1140598718
* Protocol Admin MultiSig Transaction ID: 42, 43

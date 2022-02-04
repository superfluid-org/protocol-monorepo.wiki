A [[Superfluid Agreement | About Superfluid Sgreement]] can be an open-ended relationships between parties, e.g. [[ConstantFlowAgreement | About ConstantFlowAgreement]] allows a open-ended constant flow between Bob and Alice. But Bob can run out of liquidity to sustain the flow, that's where [[Solvency Network | About Solvency Network]] comes in place to protect the network from insolvent accounts.

For solvency network to have enough time to handle insolvent accounts, the concept of "Buffer" is introduced, so that an Superfluid Agreement can take amount of tokens as buffer from an user whereby if user may lose them if they don't fulfill certain obligations, e.g. delete his flow before he runs out of liquidity.

> Note: In the code base, buffer is still referred to as deposit.

# CFA Buffer Usage

## Liquidation Period

Current design:

- A Governance parameter: `SuperfluidGovernanceConfigs.CFAv1_LIQUIDATION_PERIOD_CONFIG_KEY | CFAv1_3PS_CONFIG_KEY `.
- Buffer is paid in the same token as the flow.
- Testnet: 1 hour; Mainnet: 4 hours.

Ideas:

- We need a universal `estimateBuffer` akin to the `estimateGas` in web3.
  - Short-cut: to use a upper-bound buffer estimation
- Alternative design using gas coin for buffer:
  - use “gas tank”,
  - or “payable” function everywhere to pay for them.

## Buffer Drainage 

The speed of the CFA Buffer drainage is a function of net flow rate of an account:

- When the account available balance is negative, the account is "critical",
- when the buffer runs out, the account is "insolvent",
- otherwise the account is "solvent", and "normal".

Buffer drainage is defined as `100 (CFA Buffer remaining of the account / Total CFA buffer of the account) %`.

## 3Ps Liquidation Rules

The rule that determines who should get the remaining buffer of an account is called the "liquidation rules".

The current liquidation rules is dubbed as "3Ps":

> "3Ps: Patrician, Pleb, Pirate", but in the long run they are all dead pepes.

- Liquidation period is configured in `SuperfluidGovernanceConfigs.CFAv1_3PS_CONFIG_KEY` instead.
- Patrician is configured in `SuperfluidGovernanceConfigs.SUPERFLUID_REWARD_ADDRESS_CONFIG_KEY`.
- Patrician period_ is also configured in `SuperfluidGovernanceConfigs.CFAv1_3PS_CONFIG_KEY`.
- Pleb period is then defined as when the buffer drainage has exceeded `100 (Patrician period / Liquidation period) %`.
- Private period is then defined as when account is insolvent.

## Buffer Clipping

TODO...

## Minimum buffer:

**!NB! Minimum buffer is still experimental, and under review**

## Buffer Examples

TODO...

> Scribbling Notes from Protocol forum to be cleaned up

```
    - In order to cover minimum gas cost for sentinel.
    - Governance configuration per super token (default is 0).
    - Some sort of dynamic configuration is not yet in current implementation.
- 3Ps (Patrician/TOGA PIG, Pleb, Pirate) Rules
    - Simple: one outgoing stream account: 1 per hour outgoing = netflow -1 per hour; buffer is 4
        - it takes 4 hours to drain the deposit.
        - after the account becoming negative:
            - 0 to 1/16th buffer used, 0 to 15 minutes: patrician
            - 1/16 to 1 buffer used, 15 minutes to 4 hours: pleb
            - afterwards, pirate
    - Multiple streams case 1, 1 per hour outgoing + 0.5 per hour incoming = netflow -0.5 per hour; buffer is 4
        - it takes 8 hours to drain the deposit.
        - after the account becoming negative:
            - 0 - 1/16th buffer used; 0 to 30 minutes: patrician
            - 1/16 to 1 buffer used, 15 minutes to 8 hours: pleb
            - afterwards: pirate
    - Multiple streams case 2, 1 per hour outgoing + 1 per hour outgoing + 1 per hour incoming = netflow -1 per hour; ~~total outgoing 2 per hour; total incoming 1 per hour;~~ buffer is 8
        - it takes 8 hours to drain the deposit.
        - after the account becoming negative:
            - 0 - 1/16th buffer used; 0 to 30 minutes: patrician
            - 1/16 to 1 buffer used, 15 minutes to 8 hours: pleb
            - afterwards: pirate
    - Multiple streams case 3, 1 per hour outgoing + 1 per hour incoming + account balance negative = netflow 0; buffer is (somewhat less than) 4
        - it takes forever to drain the deposit.
        - after the account becoming negative:
            - the account is stuck in patrician, pleb or pirate period depending on how much deposit is left.
    - Other notes:
        - “after the account becoming negative:” ← this information is not on-chain, but might be very useful to make the calculation more straightforward.
```

# IDA Buffer Usage

Due to a design shortcut and now a mistake, IDA also uses Buffer for "withholding" amount of tokens for index publisher before its index subscribers claim or approved the index. A review of the [[RTB |About RTB]] structure will rectify this error.

> [[GDA | About GDA]] will need to use the buffer concept though.

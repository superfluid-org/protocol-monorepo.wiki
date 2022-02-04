A [[Superfluid Agreement | About Superfluid Sgreement]] can be an open-ended relationships between parties, e.g. [[ConstantFlowAgreement | About ConstantFlowAgreement]] allows a open-ended constant flow between Bob and Alice. But Bob can run out of liquidity to sustain the flow, that's the reason the [[Solvency Network | About Solvency Network]] is in place to protect the network from insolvent accounts.

Note: In the code base, buffer is still referred to as deposit.

... BUILD IN PROGRESS ...

## Buffer

- Buffer based on liquidation period:
    - Current buffer is paid in stream token.
    - Testnet: 1 hour; Mainnet: 4 hours.
    - Alternative using gas coin for buffer:
        - Using “payable” function,
            - We need estimateBuffer, or using a upper bound buffer just in case.
        - or use “gas tank”.
- Minimum buffer:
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
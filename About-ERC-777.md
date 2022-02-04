The Super Token contract is both [ERC-20](https://eips.ethereum.org/EIPS/eip-20) compatible and [ERC-777](https://eips.ethereum.org/EIPS/eip-777) inspired. In fact, the Super Token original contract was largely a fork OpenZeppelin ERC-777 contract, with the modification to support [[Realtime Balance|About RTB]].

Overtime, the protocol forum has examined the necessity of keeping exact semantics of the 777 standard, and has come closer to a decision to deviate from the original standard, particularly on the topic of:

- Receiver callback sementaics for `ERC20.Transfer`
- Operator semantics.

# Related Governance Processes

Not yet.

# References

- [Superfluid protocol forum E2 notes](https://hackmd.io/6C9tPvhcTUavRoUS8XCWVA)

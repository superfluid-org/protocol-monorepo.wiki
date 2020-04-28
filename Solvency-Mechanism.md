Proposals for Solvency Mechanism
================================

Baseline:
* Each outgoing stream has a _margin requirement_
* When the user goes beyond the margin, the stream can be closed by a liquidator
* Margin is set at minimum amount (1$?) OR _n_ (4?) hours worth of stream 
* The system becomes insolvent if a user's balance goes <0, as the streams keep running
* Insolvency means the system has more superTokens than underlyingTokens

### Proposal #1

**Free for all** system:
* Anyone can liquidate
* Each liquidation has its own independent bounty 
* Liquidator takes margin for liquidating

Pros: 
- Most simple to build
- Permissionless

Cons: 
* If no-one liquidates, the system becomes insolvent
* Once a margin requirement is depleted, there is no incentive to close anymore
* Small liquidations have lower incentive
* Hard to determine minimum amount for non-stablecoin tokens
* Who polices low-liquidity / low-interest tokens? 

### Proposal #2

**Bonded Monopolist:**
* Liquidator bounties all go to a central pot
* Only one liquidator is "active" at a time
* Liquidator gets the job by posting a Bond
* New liquidator can challenge and take job by posting a bigger bond
* Liquidator takes all profits from liquidations
* All losses created by insolvency situations are taken from bond (use bond money to market-buy underlying token and refill contract supplies to re-establish the peg)

Pros: 
* Similar incentive for big/small liquidations
* More profitable to run a liquidator => More professional service
* Gives a sense of crypto-economic security to the protocol (Bigger bond, more secure)
* If the system is profitable, we are unlikely to run the liquidators in the long run

Cons: 
* Not "decentralised" ? 
* No prize for second place => no-one in standby
* If no competition for Bond, not very secure in the long run
* Which currency is the bond in?
* We would likely need to run a backup system in case Monopolist goes offline 

### Proposal #3

**Bonded Cartel:**
* Similar to _Bonded Monopolist_, but with a few _slots_
* Single Prize pool, 
* Liquidators ranked by bond size
* Each cartel member is assigned a time slot. Bigger slot if higher rank
* During their time slot, they have to handle all liquidations
* If a cartel member misses a liquidation, their bond is slashed, and they lose their slot for a while
* When a cartel member misses a liquidation, the next in line takes over

Pros: 
* More *decentralized* than _bonded monopolist_
* Creates competition for the spots and to increase bond sizes
* More resilient, if one liquidator goes offline, another takes over

Cons:
* Dividing the prize makes the system less profitable for each cartel member
* There could be some collisions if slots are not well defined, making some people lose gas money
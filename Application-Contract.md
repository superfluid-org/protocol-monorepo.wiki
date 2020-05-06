Composite Agreement
===================

- Should all children agreements be closed within one block?
- Or can they be closed in nearby blocks, while ensuring the settlement time be the same.

- System is solvent, secure and user fund is safu.

Option 1:

- If one of the agreement is ended,
  - application should detect and close the composite agreement in time,
  - if else, all other agreements can be foreclosed by solvency agent, which would lead application contract dis-sync of its state (maybe).

Option 2:

- User cannot close agreement in a composite agreement,
- But in order to prevent faulty application contract.

Option 3:

- Attach a callback to the agreement data
- Each time an agreement is ended, the callback should be triggered
- If the callback fail, then all composite agreements are foreclosed
- BUT security risk of calling external contract is high.

Option 4:

a. application close the composite agreement

b. user close its agreement bypassing the application

- If one of the agreement is ended, all other agreement needs to be paused/ended in the same transaction
- In the end of the tx, external function needs to be called, if it fails it shouldn't revert the call

call back can be called "cleanup function"

we protect our state with global re-entrance lock at super agreement registry level.
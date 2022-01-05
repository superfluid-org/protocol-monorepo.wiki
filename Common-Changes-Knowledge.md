# Adding/Modifying an Entity [Event] (0)
## ETH-CONTRACTS
- When we make upgrades/updates to our contracts, we may choose to add a new event, update the name of the event or the name of one of the fields.
- If we are interested in indexing these new events and returning this data, we need to add do the following to add this information to the subgraph:
1. Add the new entity to the `schema.graphql` file.
2. Create a mapping handler function in the appropriate folder (`src/mappings/[contract]`).
3. Add the new entity under `dataSources.mapping.entities` to the appropriate dataSource in `dataSources` in both `subgraph.template.yaml` and `test-subgraph.template.yaml`. 
4. Add the new/modified event under `dataSources.mapping.eventHandlers` and its handler (name of handler function). _Look at the subgraph.template.yaml as an example._

**Note: if you want to run tests/subgraph locally after an event has been modified (contract ABI changes, so you need to rebuild contracts), look at `tasks/testenv-ctl.sh` for further guidance on the necessary steps required to do so.** 

5. 
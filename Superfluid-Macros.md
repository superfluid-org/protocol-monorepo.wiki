## Superfluid Macros

A Superfluid Macro is an onchain logic contract that provides a high-level API for applications integrating with the Superfluid protocol. Where the Superfluid host exposes low-level primitives (agreement calls, token operations, batch composition), a macro contract packages these into purpose-built actions — "schedule a stream", "set up a DCA position", and so on. A Dapp uses its macro's `encode*` view function for getting ABI-encoded params representing the intended action, and then calls `MacroForwarder.runMacro` with the macro address and this params as arguments. The forwarder transforms those params into batch operations understood by the Superfluid host contract using the macro's `buildBatchOperations` view function, and executes the resulting batch call.

The operation-building logic is deliberately placed onchain rather than in the Dapp's frontend. This is what allows the forwarder contracts to be generic: they don't need to understand any application's specific operations, only how to call a macro and forward the resulting batch. Because the host supports batch calls with nested EIP-2771 forwarding, a macro can compose operations across multiple contracts — including non-Superfluid contracts that recognize the [host's ERC2771Forwarder](https://github.com/superfluid-org/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/interfaces/superfluid/ISuperfluid.sol#L659) as a trusted forwarder.

### User-Defined Macro Contracts

Every macro implements the [`IUserDefinedMacro`](https://github.com/superfluid-org/protocol-monorepo/blob/dev/packages/ethereum-contracts/contracts/interfaces/utils/IUserDefinedMacro.sol) interface:

- **`buildBatchOperations(host, params, msgSender)`** — decodes application-specific parameters and returns a list of `ISuperfluid.Operation` items to be executed as a batch.
- **`postCheck(host, params, msgSender)`** — an optional post-execution hook that can revert if the resulting state doesn't meet expectations (e.g., verifying a reward was paid).

By convention, macros shall also expose `encode*` view functions that take typed arguments and return ABI-encoded bytes, making them easier to interact with from Dapps and block explorers.

### MacroForwarder

The `MacroForwarder` is the simpler of two forwarder implementations. Its `runMacro(macro, params)` call passes `msg.sender` to the macro and forwards the resulting batch to the host via EIP-2771. The caller must sign and submit the transaction themselves. Compared to plain batch calls to the host contract, this provides a convenience layer: macros abstract away batch composition, freeing Dapp developers from manually constructing low-level host calls.

### Only712MacroForwarder

The `Only712MacroForwarder` adds EIP-712 signature verification, making it possible for a user to sign an intent offline and have a designated relayer submit it onchain. The forwarder contract verifies the signature, then forwards the resulting operations with the *signer's* address encoded per EIP-2771. This can also enable gasless user experiences where the relayer pays for gas.

Macros intended for this forwarder implement `IUserDefined712Macro`, which adds three methods for EIP-712 type information:

- **`getPrimaryTypeName(params)`** — the top-level type name displayed prominently by wallets (e.g., `"ScheduleStream"`).
- **`getActionTypeDefinition(params)`** — the EIP-712 type definition for the action, which must be named `Action` and should contain human-readable fields.
- **`getActionStructHash(params)`** — the EIP-712 struct hash of the action data.

#### What the User Sees When Signing

<img width="500" height="1600" alt="image" src="https://github.com/user-attachments/assets/5ec7e787-21fd-4191-94f7-6188c9729e14" />

The EIP-712 typed data presented to the wallet has a two-part structure.
The **Action** component is defined by the macro and should render all important details in human-readable form.
Per convention this should include a field `description` which concisely describes the action to be signed, for example "Create flow schedule of 1 ETHx/day to 0x30B125d5Fc58c1b8E3cCB2F1C71a1Cc847f024eE starting 2026-02-12 03:00 UTC ending 2026-03-12 03:00 UTC". Note how this includes timestamps and a flowrate expressed in a human readable way. The conventional way of using EIP-712 would just render unix timestamps and a wei/s flowrate, none of which is actually human readable. Such description strings are to be composed by the macro contract from string templates and action specific arguments. This makes the macro an effective protection against a malicious or hacked frontend.
The **Security** component contains fields which will usually be set automatically by the Dapp frontend and carries `domain`, `provider`, `validAfter`, `validBefore`, and `nonce` fields. Note that the `domain` field here is distinct from the [EIP-712 concept of a _signing domain_](https://eips.ethereum.org/EIPS/eip-712#definition-of-domainseparator) (which designates the _verifying contract_).

A careful user can verify their intent by checking:

1. The **verifying contract** matches the canonical `Only712MacroForwarder` address (TODO: see if we can make this more human readable with ENS)
2. The **primary type name** matches the expected action
3. The **action fields** content matches the parameters chosen by the user

#### Provider Framework

The forwarder does not accept relayed transactions from arbitrary accounts. Relaying is restricted through a **provider** system backed by an [onchain ACL](https://github.com/superfluid-org/protocol-monorepo/wiki/SimpleACL). A provider is identified by a name string (e.g., `macros.superfluid.eth`) and has one or more registered relayer accounts. When `runMacro` is called, the forwarder checks that `msg.sender` holds the ACL role corresponding to the `provider` named in the signed Security data.

This is the onchain enforcement mechanism. The offchain complement is a curation process: before allowlisting a macro, a provider should verify that (1) the macro contract is not upgradeable and (2) the action fields shown to users for signing are human-readable and faithfully represent the operations that will be executed.

The Security struct also contains a `domain` field — the DNS or ENS name of the Dapp (e.g., `superboring.xyz`). This is distinct from the EIP-712 signing domain. Its purpose is to prevent a compromised Dapp from impersonating another: the provider verifies that incoming relay requests match the macro address and domain recorded during registration.

Together, the provider ACL and domain binding ensure that even if a Dapp's frontend is compromised, an attacker cannot succeed with a phishing attack where the users sees familiar signing requests, but a malicious macro encodes operations not matching. The provider would not relay such messages using an unknown macro, and the forwarder wouldn't accept it if being relayed from an unknown account.

#### Replay Protection

Nonces follow ERC-4337 semantics: each 256-bit nonce consists of a 192-bit key and a 64-bit sequence number. Within a given key, sequence numbers must be used in order (0, 1, 2, ...). Different keys are independent, allowing a signer to have multiple non-blocking streams of pending signed messages. The forwarder also enforces a validity time window via `validAfter` and `validBefore` (where `validBefore = 0` means unbounded).

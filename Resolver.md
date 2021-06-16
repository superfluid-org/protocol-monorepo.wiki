# Background

A resolver is a non-standard name system used by the Superfluid Protocol in order to be able to discovery addresses on all networks regardless the presence of a standard one such as ENS.

The current implementation spawns of from a testing implementation called `TestResolver`, it only has setter/getter for mapping names and addresses.

The addresses of the resolvers on each network could be found at the [Superfluid Network Directory](https://docs.superfluid.finance/superfluid/resources/networks).

# Superfluid Protocol Discovery

Different _protocol release versions_ of Superfluid Protocol deployment could be registered on the resolver.

The current publicly released _protocol release version_ is "v1".

To discover the Superfluid host contract resolver key `Superfluid.${protocol_release_version}` is used.

Additional addressed of the core protocol could be then discovered through the host contract itself.

# Use Cases

## Framework Loading

Loading sequence:

- `Superfluid.${protocol_release_version}` - Load host contract address
- ISuperfluid.getAgreementClass(id("org.superfluid-finance.agreements.ConstantFlowAgreement.v1")) - Load CFA contract address
- ISuperfluid.getAgreementClass(id("org.superfluid-finance.agreements.InstantDistributionAgreement.v1")) - Load IDA contract address
- ISuperfluid.getSuperTokenFactory() - Load super token factory address

## Token Listing

### Resolver keys

- `tokens.${non_super_token_symbol}` - All non super tokens are stored here.
- `supertokens.${protocol_release_version}.${super_token_symbol` - Super tokens are registered here.

### JS-SDK loading logic

`sf.load(name_or_address)`

A. If provided as address, then symbol is loaded and go to step B.

B. Order of attempts for the names:

B.1 Use nativeTokenSymbol (ETH/xDAI/MATIC), then ETHx/xDAIx/MATICx will be the super token key for loading.
B.2 Use underlying token, then `TOKENx` will be the super token key for loading.
B.3 If not registered as an underlying token (`tokens.SYMBOL` does not exist), then it is used as super token key directly.

### Test if the token is listed

A. Test if `superTokens.${protocol_release_version}.${super_token_symbol}` matches the super token address.

# Upgrade to New Version

- Same address for all networks? (Might be an assumption that can be false for new type of network)
- Emit logs, in order to be indexed.

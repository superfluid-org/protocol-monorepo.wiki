# Background

A resolver is a custom name system used by the Superfluid Protocol in order to be able to discovery addresses on all networks regardless the presence of a standard one such as ENS.

The current implementation spawns of from a testing implementation called `TestResolver`, it only has setter/getter for mapping names and addresses.

The addresses of the resolvers on each network could be found at the [Superfluid Network Directory](https://docs.superfluid.finance/superfluid/resources/networks).

# Superfluid Protocol Discovery

Different _protocol release versions_ of Superfluid Protocol deployment could be registered on the resolver.

The current publicly released _protocol release version_ is "v1".

To discover the Superfluid host contract resolver key `Superfluid.${protocol_release_version}` is used.

Additional addressed of the core protocol could be then discovered through the host contract itself.

# Token Listing Standard


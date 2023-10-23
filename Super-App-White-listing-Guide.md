### Is this relevant for me?

This instructions apply to you only if you are deploying a Super App on a network where [Super App Registration](https://github.com/superfluid-finance/protocol-monorepo/wiki/About-App-Registry) which is permissioned.  
Super App registration is **not** permissioned on testnets and on some mainnets.  
In order to find out if it is, query `host.APP_WHITE_LISTING_ENABLED()`.  
You can conveniently do so by heading to the _protocol_ section of the console (e.g. [here](https://console.superfluid.finance/matic/protocol) for Polygon Mainnet), click the Explorer link for _Host_, then in the Explorer navigate to Contract -> Read as Proxy, then expand _WHITE_LISTING_ENABLED_
![image](https://github.com/superfluid-finance/protocol-monorepo/assets/5479136/442b460c-d1e9-419e-8483-12235ca19f0a)

If this shows _False_, Super App Registration is not permissioned and you don't need to read on.  
If however like in this screenshot this shows _True_, Super App Registration is permissioned, in this case read on:

### Permissioned App Registration

Once you know App Registration is permissioned, you need to get a _deployer_ account whitelisted.  
A _deployer_ can be an EOA or a contract.

If you're deploying a single Super App, the recommended method is for the Super App to register itself in the constructor or in an initialize method, by invoking `host.registerApp(configWord)`.  
In this case, you need to get the EOA doing this transaction whitelisted beforehand.

If you're going to deploy multiple instances of a Super App, e.g. using a factory pattern, you may instead want to get a contract whitelisted as _deployer_. In this case that contract shall register Super Apps by invoking `host.registerApp(app, configWord)` (note the additional argument `app`).

In case you want to deviate from this recommendations, keep this in mind:
- If `registerApp(configWord)` is used, `tx.origin` needs to have been whitelisted
- If `registerApp(app, configWord)` is used, the `msg.sender` needs to have been whitelisted

If you need help or further clarification about the process, please [join our Discord](http://discord.superfluid.finance/) and contact the Superfluid dev team in the _#development_ channel.
## Super Token Classification Legend

![image](https://user-images.githubusercontent.com/186660/165921282-ef2d077b-d4ac-41ce-91a1-90e018da8dc3.png)

## Adjective 1: Listed or unlisted in resolver?

It's used by js-sdk.

(Optional) `Listed` vs `Unlisted`

## Adjective 2: Is it using governed Super Token Logic?

- Super token will use a version of super token logic that is created by the governance.
    - Upgradability: non-upgradable, semi-upgradable, full-upgradable.
- It doesn't imply anything related to security.

Combinations:

- `Governed` (`non-upgradable` | `semi-upgradable` | `full-upgradable`)
- `Independent`

## Adjective 3: Token type

| Token Type | Has Underlying? | Custom Logic Exntensions | Examples |
|------------|-----------------|--------------------------|----------|
|Wrapped-ERC20 Super Token	|ERC20		| N/A |USDCx, ETHx(matic), ETHx(xDAI), ”Wrapper Super Token” → Wrapped-ERC20 Super Token |
|Custom Wrapped-Coin Super Token|	Native Asset|	SETH	|ETHx(goerli), MATICx, xDAIx, ”Native-Asset Super Token” |
|Custom Super Token Features	|No	|Burnable,Capped,Mintable,Pre-minted	|MIVA - Custom Pre-minted Super Token, ”Native Super Token” -> Old, name for "Custom pre-minted Super Token",Tentative new name: “Pure Super Token”|
|Unsupported Custom Super Token Features	|No	|Blacklist-able,Pausable|


## Cathulhu Token

Listed governed full-upgradable custom mintable pre-minted blacklist-able pausable capped burnable **Super Token** 💥 BMF💥
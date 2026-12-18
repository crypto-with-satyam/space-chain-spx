# Space Chain (SPX)

Space Chain (SPX) is a BEP-20 token deployed on BNB Smart Chain (BSC).

> **Transparency notice:** The contract address below is the authoritative on-chain identifier. Inspect the live explorer record before interacting. Publishing source code or obtaining source verification is not a security audit and does not establish investment safety.

## Token details

| Field | Value |
|---|---|
| Name | Space Chain |
| Symbol | SPX |
| Network | BNB Smart Chain (BSC) |
| Chain ID | 56 |
| Contract | [0x04d666DD397Cb149Dc84CB6b63008d7C78b7D4BC](https://bscscan.com/address/0x04d666DD397Cb149Dc84CB6b63008d7C78b7D4BC) |
| Decimals | 18 |
| Initial supply | 110,000,000 SPX |
| Deployment transaction | [0xa85848c1d057688418f0acaf95c688c424f5d047cce45ca836b6222aa9332bab](https://bscscan.com/tx/0xa85848c1d057688418f0acaf95c688c424f5d047cce45ca836b6222aa9332bab) |

## Public source code

- Main Solidity contract: [contracts/SpaceChain.sol](contracts/SpaceChain.sol)
- Sourcify contract record: [View source record](https://repo.sourcify.dev/56/0x04d666DD397Cb149Dc84CB6b63008d7C78b7D4BC/)
- BscScan contract page: [View contract and verification status](https://bscscan.com/address/0x04d666DD397Cb149Dc84CB6b63008d7C78b7D4BC#code)

The Solidity file in this repository was taken from the Sourcify source archive supplied for this contract. Check the Sourcify and BscScan records against the deployed address before relying on any local copy.

## Contract behaviour described by the published source

- ERC-20 token name: Space Chain; symbol: SPX.
- Initial supply: 110,000,000 SPX, minted to the constructor's `initialOwner`.
- Transfer fee constant: 5 basis points (0.05%).
- Fee destination configured in the source: `0x218210f1dc6076Af0A7fD049d5915f623FAffbF7`.
- The source exempts minting, burning, and transfers involving the fee wallet from the fee calculation.
- The owner can pause and unpause token transfers.

These are descriptions of the published source code, not a security audit or a guarantee about market behaviour.

## Official links

- [BscScan contract page](https://bscscan.com/address/0x04d666DD397Cb149Dc84CB6b63008d7C78b7D4BC)
- [ApeSpace token page](https://apespace.io/bsc/0x04d666dd397cb149dc84cb6b63008d7c78b7d4bc)
- [DEX Screener search by contract](https://dexscreener.com/bsc/0x04d666dd397cb149dc84cb6b63008d7c78b7d4bc)

## Important risk information

- SPX is a volatile crypto asset. Its price can rise or fall substantially.
- No return, profit, liquidity, listing, or future development outcome is guaranteed.
- Source verification is not a security audit and does not establish that a token is safe.
- Check liquidity, holder distribution, trading activity, ownership permissions, and contract functions independently before interacting.
- Never share seed phrases or private keys. No project representative should ask for them.

## Project status

This repository documents the deployed SPX token source and related public information. Any future blockchain, product, payment, or ecosystem plans should be treated as proposals until they are implemented and independently verifiable.

## Contributions

Issues and documentation improvements are welcome. Please include reproducible details and link to relevant on-chain transactions where applicable.

# NFT Marketplace

Assignment 6: marketplace that sells Tanzeel Cards NFTs for Tanzeel (TNL) tokens, built in Remix.

- Contract: `contracts/NFTMarketplace.sol`
- Price: 5 TNL (5 * 10 ** 18)
- Constructor arguments: token address first, then NFT address.
- Sepolia deployment: to be done with MetaMask.

## Checked
- Compiled in Remix with Solidity 0.8.24; pragma ^0.8.20.
- Remix VM test: approved the marketplace for 5 TNL, then called buy().
- Marketplace token balance after buy: 5 TNL.
- New NFT (token ID 3) owner: the buyer.

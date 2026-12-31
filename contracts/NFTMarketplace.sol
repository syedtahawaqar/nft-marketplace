// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

// This tells the marketplace how to call mint on the NFT contract
interface ITanzeelNFT {
    function mint(address to) external returns (uint256);
}

// Assignment 6: buy one NFT with 5 ERC-20 tokens
contract NFTMarketplace {
    IERC20 public token;
    ITanzeelNFT public nft;
    // Price of one NFT is 5 tokens
    uint256 public price = 5 * 10 ** 18;

    event Bought(address buyer, uint256 tokenId);

    // Save the token address and NFT address
    constructor(address tokenAddress, address nftAddress) {
        token = IERC20(tokenAddress);
        nft = ITanzeelNFT(nftAddress);
    }

    // Take 5 tokens from buyer, then mint one NFT for buyer
    function buy() public {
        require(
            token.transferFrom(msg.sender, address(this), price),
            "payment fail"
        );
        uint256 tokenId = nft.mint(msg.sender);
        emit Bought(msg.sender, tokenId);
    }
}

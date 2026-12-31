// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

interface ITanzeelNFT {
    function mint(address to) external returns (uint256);
}

contract NFTMarketplace {
    IERC20 public token;
    ITanzeelNFT public nft;
    uint256 public price = 5 * 10 ** 18;

    event Bought(address buyer, uint256 tokenId);

    constructor(address tokenAddress, address nftAddress) {
        token = IERC20(tokenAddress);
        nft = ITanzeelNFT(nftAddress);
    }

    function buy() public {
        require(
            token.transferFrom(msg.sender, address(this), price),
            "payment fail"
        );
        uint256 tokenId = nft.mint(msg.sender);
        emit Bought(msg.sender, tokenId);
    }
}

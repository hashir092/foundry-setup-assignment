// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract HashirNFT is ERC721, Ownable {
    uint256 public nextTokenId;

    constructor() ERC721("Hashir NFT", "HNFT") Ownable(msg.sender) {}

    function mint(address to) public onlyOwner {
        _safeMint(to, nextTokenId);
        nextTokenId++;
    }
}

// ERC721 kya hai?
// ERC721 ek standard hai jo NFTs (Non-Fungible Tokens) banane ke liye use hota hai.
// Non-Fungible ka matlab: Har token unique hota hai.
// 2. ERC721 – Non-Fungible Tokens (NFTs)
// - Aise tokens jo unique hote hain.
// - Har token ki apni separate identity hoti hai.
// - Example: Digital artwork, NFT collectibles.
// - Use: Digital ownership aur unique assets.

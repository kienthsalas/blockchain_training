// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @notice Owner-mintable ERC-721 NFT collection for the Caraga EVM workshop.
contract WorkshopNFT is ERC721URIStorage, Ownable {
    uint256 private _nextTokenId;

    constructor(
        string memory name_,
        string memory symbol_
    ) ERC721(name_, symbol_) Ownable(msg.sender) {}

    function mint(
        address recipient,
        string calldata metadataURI
    ) external onlyOwner returns (uint256 tokenId) {
        require(recipient != address(0), "Invalid recipient");
        require(bytes(metadataURI).length > 0, "Metadata URI is required");

        tokenId = _nextTokenId;
        _nextTokenId += 1;

        _safeMint(recipient, tokenId);
        _setTokenURI(tokenId, metadataURI);
    }
}
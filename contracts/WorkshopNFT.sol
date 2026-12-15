// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @notice Owner-mintable ERC-721 collection with an immutable maximum supply.
contract WorkshopNFT is ERC721URIStorage, Ownable {
    uint256 private _nextTokenId;
    uint256 public immutable maxSupply;
    uint256 public totalSupply;

    constructor(
        string memory name_,
        string memory symbol_,
        uint256 maxSupply_
    ) ERC721(name_, symbol_) Ownable(msg.sender) {
        require(maxSupply_ > 0, "Max supply must be positive");
        maxSupply = maxSupply_;
    }

    function mint(
        address recipient,
        string calldata metadataURI
    ) external onlyOwner returns (uint256 tokenId) {
        require(recipient != address(0), "Invalid recipient");
        require(bytes(metadataURI).length > 0, "Metadata URI is required");
        require(totalSupply < maxSupply, "Maximum supply reached");

        tokenId = _nextTokenId;
        _nextTokenId += 1;
        totalSupply += 1;

        _safeMint(recipient, tokenId);
        _setTokenURI(tokenId, metadataURI);
    }
}
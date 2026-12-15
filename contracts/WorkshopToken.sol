// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/// @notice Fixed-supply ERC-20 token for the Caraga EVM workshop.
contract WorkshopToken is ERC20 {
    constructor(
        string memory name_,
        string memory symbol_,
        uint256 initialSupply_
    ) ERC20(name_, symbol_) {
        require(initialSupply_ > 0, "Initial supply must be greater than zero");
        _mint(msg.sender, initialSupply_ * 10 ** decimals());
    }
}
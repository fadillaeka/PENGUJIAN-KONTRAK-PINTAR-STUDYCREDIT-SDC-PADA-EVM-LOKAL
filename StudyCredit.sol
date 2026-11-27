// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract StudyCredit is ERC20, Ownable {
    error ZeroAmount();

    uint256 public constant INITIAL_SUPPLY_TOKENS = 1_000;

    constructor(address initialOwner)
        ERC20("StudyCredit", "SDC")
        Ownable(initialOwner)
    {
        _mint(initialOwner, INITIAL_SUPPLY_TOKENS * (10 ** decimals()));
    }

    function mintCredit(address to, uint256 amount) external onlyOwner {
        if (amount == 0) {
            revert ZeroAmount();
        }
        _mint(to, amount);
    }
}
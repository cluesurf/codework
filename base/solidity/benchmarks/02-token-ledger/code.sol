// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract TokenLedger {
    error Unauthorized();
    error ZeroAddress();
    error ZeroAmount();
    error InsufficientBalance(uint256 available, uint256 required);

    address public immutable owner;
    uint256 public totalSupply;
    mapping(address => uint256) private balances;

    constructor() {
        owner = msg.sender;
    }

    function balance_of(address account) external view returns (uint256) {
        return balances[account];
    }

    function mint(address recipient, uint256 amount) external {
        if (msg.sender != owner) revert Unauthorized();
        if (recipient == address(0)) revert ZeroAddress();
        if (amount == 0) revert ZeroAmount();
        balances[recipient] += amount;
        totalSupply += amount;
    }

    function transfer(address recipient, uint256 amount) external returns (bool) {
        if (recipient == address(0)) revert ZeroAddress();
        if (amount == 0) revert ZeroAmount();
        uint256 senderBalance = balances[msg.sender];
        if (senderBalance < amount) {
            revert InsufficientBalance(senderBalance, amount);
        }
        unchecked {
            balances[msg.sender] = senderBalance - amount;
        }
        balances[recipient] += amount;
        return true;
    }
}

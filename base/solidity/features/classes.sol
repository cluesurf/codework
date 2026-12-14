// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract BankAccount {
    string public owner;
    uint256 public balance;

    constructor(string memory accountOwner, uint256 initialBalance) {
        owner = accountOwner;
        balance = initialBalance;
    }

    function deposit(uint256 amount) external returns (uint256) {
        balance += amount;
        return balance;
    }
}

contract BankDemo {
    function run() external returns (uint256 aliceBalance, uint256 bobBalance) {
        BankAccount alice = new BankAccount("Alice", 100);
        BankAccount bob = new BankAccount("Bob", 20);
        aliceBalance = alice.deposit(50);
        bobBalance = bob.balance();
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract HelloState {
    string private greeting;
    uint256 private constant VERSION = 1;

    constructor(string memory initialGreeting) {
        greeting = initialGreeting;
    }

    function getGreeting() external view returns (string memory) {
        return greeting;
    }

    function getVersion() external pure returns (uint256) {
        return VERSION;
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract StringLiterals {
    function inspectGreeting() external pure returns (string memory greeting, uint256 byteLen) {
        greeting = "Hello, \"world\"\n";
        byteLen = bytes(greeting).length;
    }
}

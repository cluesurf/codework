// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract StaticTyping {
    function lineTotal(uint256 unitPrice, uint256 quantity) external pure returns (uint256) {
        return unitPrice * quantity;
    }
}

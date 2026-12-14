// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract CheckedBoundsTrapping {
    function readElement(uint256 index) external pure returns (uint256) {
        uint256[3] memory items = [uint256(10), 20, 30];
        // Reverts deterministically with Panic(0x32) when index >= 3.
        return items[index];
    }
}

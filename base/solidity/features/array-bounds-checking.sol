// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ArrayBoundsChecking {
    function readAt(uint256 index) external pure returns (uint256) {
        uint256[3] memory nums = [uint256(10), 20, 30];
        // readAt(2) -> 30; readAt(5) traps with Panic(0x32).
        return nums[index];
    }
}

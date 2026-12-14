// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract CalldataSlices {
    function sumMiddle(uint256[] calldata items) external pure returns (uint256 total) {
        // Zero-copy slice directly over calldata from index 1 (inclusive) to 4 (exclusive).
        uint256[] calldata middle = items[1:4];
        for (uint256 i = 0; i < middle.length; i++) {
            total += middle[i];
        }
    }
}

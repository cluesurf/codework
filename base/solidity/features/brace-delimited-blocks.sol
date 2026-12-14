// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract BraceBlocks {
    function clamp(int256 value, int256 low, int256 high) external pure returns (int256) {
        if (value < low) {
            return low;
        }
        if (value > high) {
            return high;
        }
        return value;
    }
}

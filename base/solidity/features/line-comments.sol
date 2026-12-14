// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract LineComments {
    // Returns twice the given integer input
    function doubleValue(int256 n) external pure returns (int256) {
        return 2 * n; // Multiply the input by 2
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract PureFunctions {
    // Reading state, block metadata, or emitting logs inside pure is a compile-time error.
    function squareSum(int256 a, int256 b) external pure returns (int256) {
        return a * a + b * b;
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ThreeClauseLoops {
    function sum_powers_below(uint256 limit) external pure returns (uint256 total) {
        for (uint256 x = 1; x < limit; x *= 2) {
            total += x;
        }
    }
}

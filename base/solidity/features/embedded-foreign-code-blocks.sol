// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract EmbeddedYul {
    function addFast(int256 a, int256 b) external pure returns (int256 result) {
        assembly {
            result := add(a, b)
        }
    }
}

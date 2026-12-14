// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract SecretCounter {
    uint256 private count;

    function next() external returns (uint256) {
        count += 1;
        return count;
    }
}

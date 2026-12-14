// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ConstantDeclarations {
    uint256 public constant MAX_RETRIES = 3;

    function totalAttempts(uint256 extra) external pure returns (uint256) {
        return MAX_RETRIES + extra;
    }
}

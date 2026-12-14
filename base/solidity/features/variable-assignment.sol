// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract VariableAssignment {
    function computeScore() external pure returns (uint256) {
        uint256 score = 10;
        score = score + 15;
        score = 40;
        return score;
    }
}

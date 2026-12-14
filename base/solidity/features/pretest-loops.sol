// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract PretestLoops {
    function halvings(uint256 n) external pure returns (uint256 steps) {
        while (n > 1) {
            n /= 2;
            steps += 1;
        }
    }
}

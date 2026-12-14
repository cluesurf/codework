// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract PosttestLoops {
    function count_digits(uint256 n) external pure returns (uint256 digits) {
        do {
            digits += 1;
            n /= 10;
        } while (n > 0);
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract Assertions {
    function positiveRatio(int256 numerator, int256 denominator) external pure returns (int256) {
        assert(denominator > 0);
        return numerator / denominator;
    }
}

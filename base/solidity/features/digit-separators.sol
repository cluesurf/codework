// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract DigitSeparators {
    uint256 public constant ONE_MILLION = 1_000_000;

    function matchesPlainLiteral() external pure returns (bool) {
        return ONE_MILLION == 1000000;
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract DurationLiterals {
    function timeoutValues() external pure returns (uint256 totalSeconds, uint256 totalMillis) {
        uint256 timeout = 2 minutes + 30 seconds;
        totalSeconds = timeout;
        totalMillis = timeout * 1000;
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract BooleanValues {
    function evaluateFlags() external pure returns (bool canRun, bool failed, bool compared) {
        bool isReady = true;
        bool hasError = false;
        canRun = isReady && !hasError;
        failed = !isReady || hasError;
        compared = false || (3 > 5);
        // Passing integer 1 where bool is required is a compile-time type error.
    }
}

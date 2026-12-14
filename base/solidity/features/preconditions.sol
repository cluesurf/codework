// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract Preconditions {
    function safe_div(int256 a, int256 b) public pure returns (int256) {
        require(b != 0, "precondition violated: divisor must be nonzero");
        return a / b;
    }

    function guardedCall(int256 a, int256 b) external pure returns (int256) {
        if (b != 0) {
            return safe_div(a, b);
        }
        return 0;
    }
}

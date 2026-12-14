// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract Postconditions {
    function abs_val(int256 x) external pure returns (int256 result) {
        require(x > type(int256).min, "min int overflows negation");
        result = x >= 0 ? x : -x;
        // Checked at runtime and verified statically by Solidity SMTChecker.
        assert(result >= 0 && (result == x || result == -x));
    }
}

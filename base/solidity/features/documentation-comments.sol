// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

/// @title Numeric doubling helpers
contract DocComments {
    /// @notice Doubles the supplied integer value.
    /// @param n The integer input to double.
    /// @return doubled The product 2 * n.
    function double(int256 n) external pure returns (int256 doubled) {
        return 2 * n;
    }
}

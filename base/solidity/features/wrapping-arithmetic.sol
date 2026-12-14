// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract WrappingArithmetic {
    function wrappingAdd(uint8 a, uint8 b) external pure returns (uint8) {
        unchecked {
            return a + b;
        }
    }

    function wrappingSub(uint8 a, uint8 b) external pure returns (uint8) {
        unchecked {
            return a - b;
        }
    }
}

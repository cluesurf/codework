// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract CheckedArithmetic {
    // Solidity 0.8+ enables checked arithmetic by default.
    // checkedAdd(200, 50) -> 250; checkedAdd(250, 10) reverts with Panic(0x11).
    function checkedAdd(uint8 a, uint8 b) external pure returns (uint8) {
        return a + b;
    }
}

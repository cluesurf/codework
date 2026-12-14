// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract BitwiseOperators {
    function evaluateMasks()
        external
        pure
        returns (uint8 andVal, uint8 orVal, uint8 xorVal, uint8 notVal)
    {
        uint8 maskA = 0x0C; // 0b1100
        uint8 maskB = 0x0A; // 0b1010
        andVal = maskA & maskB;        // 8
        orVal = maskA | maskB;         // 14
        xorVal = maskA ^ maskB;        // 6
        notVal = (~maskA) & 0x0F;      // 3
    }
}

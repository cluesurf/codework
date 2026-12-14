// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ShiftOperators {
    function evaluateShifts()
        external
        pure
        returns (uint32 leftShift, int32 arithRight, uint32 logicalRight)
    {
        leftShift = uint32(3) << 2;                 // 12
        arithRight = int32(-16) >> 2;               // -4
        logicalRight = uint32(int32(-16)) >> 2;     // 1073741820
    }
}

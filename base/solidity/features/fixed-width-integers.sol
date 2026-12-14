// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract FixedWidthIntegers {
    function inspectWidths()
        external
        pure
        returns (int8 small, uint16 port, int64 counter, bool atMax)
    {
        small = 127;                // 1 byte (int8)
        port = 65535;               // 2 bytes (uint16)
        counter = 1_000_000_000_000; // 8 bytes (int64)
        atMax = (small == type(int8).max) && (port == type(uint16).max);
    }
}

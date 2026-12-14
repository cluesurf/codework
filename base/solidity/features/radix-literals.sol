// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract RadixLiterals {
    // Solidity supports decimal and 0x hexadecimal integer literals natively.
    function verifyFortyTwo() external pure returns (bool) {
        uint256 decVal = 42;
        uint256 hexVal = 0x2A;
        uint256 binVal = parseBase("101010", 2);
        uint256 octVal = parseBase("52", 8);
        return decVal == 42 && hexVal == 42 && binVal == 42 && octVal == 42;
    }

    function parseBase(bytes memory digits, uint256 base) internal pure returns (uint256 acc) {
        for (uint256 i = 0; i < digits.length; i++) {
            acc = acc * base + (uint8(digits[i]) - 48);
        }
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract OverloadResolution {
    function describe(int256 value) public pure returns (string memory) {
        return string.concat("int: ", toDecimal(value));
    }

    function describe(string memory value) public pure returns (string memory) {
        return string.concat("text: ", value);
    }

    function describe(int256 first, int256 second) public pure returns (string memory) {
        return string.concat("pair: ", toDecimal(first + second));
    }

    function demo() external pure returns (string memory, string memory, string memory) {
        return (describe(42), describe("hi"), describe(3, 4));
    }

    function toDecimal(int256 n) internal pure returns (string memory) {
        if (n == 0) return "0";
        bool neg = n < 0;
        uint256 mag = neg ? uint256(-n) : uint256(n);
        uint256 len;
        for (uint256 t = mag; t > 0; t /= 10) len += 1;
        bytes memory buf = new bytes(neg ? len + 1 : len);
        if (neg) buf[0] = "-";
        for (uint256 i = buf.length; mag > 0; i--) {
            buf[i - 1] = bytes1(uint8(48 + (mag % 10)));
            mag /= 10;
        }
        return string(buf);
    }
}

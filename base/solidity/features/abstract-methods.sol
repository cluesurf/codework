// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

abstract contract Shape {
    function area() public view virtual returns (uint256);

    function summary() external view returns (string memory) {
        return string.concat("area=", toDecimal(area()));
    }

    function toDecimal(uint256 n) internal pure returns (string memory) {
        if (n == 0) return "0";
        uint256 len;
        for (uint256 t = n; t > 0; t /= 10) len += 1;
        bytes memory buf = new bytes(len);
        for (uint256 i = len; i > 0; i--) {
            buf[i - 1] = bytes1(uint8(48 + (n % 10)));
            n /= 10;
        }
        return string(buf);
    }
}

contract Rectangle is Shape {
    uint256 public width;
    uint256 public height;

    constructor(uint256 w, uint256 h) {
        width = w;
        height = h;
    }

    function area() public view override returns (uint256) {
        return width * height;
    }
}

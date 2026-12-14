// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract Rectangle {
    uint256 public immutable width;
    uint256 public immutable height;
    uint256 public immutable area;

    constructor(int256 w, int256 h) {
        require(w > 0 && h > 0, "Width and height must be positive");
        width = uint256(w);
        height = uint256(h);
        area = width * height;
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract Destructuring {
    struct Point {
        uint256 x;
        uint256 y;
    }

    function unpackPoint(Point memory p) internal pure returns (uint256, uint256) {
        return (p.x, p.y);
    }

    function demo() external pure returns (uint256, uint256, string memory, uint256) {
        (uint256 x, uint256 y) = unpackPoint(Point({x: 3, y: 4}));
        (string memory name, uint256 score) = ("Ada", 42);
        return (x, y, name, score);
    }
}

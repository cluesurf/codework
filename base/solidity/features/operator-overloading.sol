// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

type Vec2 is uint256;

using {addVec2 as +} for Vec2 global;

function makeVec2(int128 x, int128 y) pure returns (Vec2) {
    uint256 packed = (uint256(uint128(x)) << 128) | uint256(uint128(y));
    return Vec2.wrap(packed);
}

function splitVec2(Vec2 v) pure returns (int128 x, int128 y) {
    uint256 raw = Vec2.unwrap(v);
    x = int128(uint128(raw >> 128));
    y = int128(uint128(raw));
}

function addVec2(Vec2 a, Vec2 b) pure returns (Vec2) {
    (int128 ax, int128 ay) = splitVec2(a);
    (int128 bx, int128 by) = splitVec2(b);
    return makeVec2(ax + bx, ay + by);
}

contract VectorMath {
    function sumDemo() external pure returns (int128 x, int128 y) {
        Vec2 total = makeVec2(1, 2) + makeVec2(3, 4);
        return splitVec2(total);
    }
}

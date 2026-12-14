// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract LexicalScope {
    uint256 private constant base = 10;

    function addBase(uint256 x) internal pure returns (uint256) {
        return x + base;
    }

    function callWithShadowedLocal() external pure returns (uint256) {
        uint256 base = 100;
        assert(base == 100);
        return addBase(5);
    }
}

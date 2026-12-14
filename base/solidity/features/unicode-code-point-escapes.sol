// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract UnicodeEscapes {
    function buildBadge() external pure returns (string memory badge, uint256 utf8Bytes) {
        // \u03BB encodes U+03BB (lambda); the unicode prefix allows UTF-8 astral characters directly.
        badge = unicode"\u03BB 🚀";
        utf8Bytes = bytes(badge).length;
    }
}

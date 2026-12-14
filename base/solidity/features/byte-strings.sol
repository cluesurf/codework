// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ByteStrings {
    bytes4 public constant MAGIC_HEX = hex"504e470a";

    function inspectMagic()
        external
        pure
        returns (uint256 count, uint8 b0, uint8 b1, uint8 b2, uint8 b3)
    {
        bytes memory magic = "PNG\x0a";
        return (magic.length, uint8(magic[0]), uint8(magic[1]), uint8(magic[2]), uint8(magic[3]));
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract UnsafeBlocks {
    function readUnchecked(uint256[] memory items, uint256 index)
        external
        pure
        returns (uint256 value)
    {
        // Direct unchecked memory read is confined inside an explicit assembly block.
        // Outside assembly, items[index] always enforces runtime bounds checking.
        assembly {
            value := mload(add(add(items, 0x20), mul(index, 0x20)))
        }
    }
}

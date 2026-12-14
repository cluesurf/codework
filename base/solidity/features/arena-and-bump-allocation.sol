// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract BumpArena {
    function buildAndResetTokens()
        external
        pure
        returns (uint256 sum, uint256 usedBytes, uint256 afterReset)
    {
        assembly {
            // EVM memory is a linear bump arena rooted at the free memory pointer (0x40).
            let mark := mload(0x40)
            let cursor := mark
            for { let i := 0 } lt(i, 3) { i := add(i, 1) } {
                mstore(cursor, add(i, 10))
                cursor := add(cursor, 0x20)
            }
            mstore(0x40, cursor)
            usedBytes := sub(mload(0x40), mark)
            sum := add(add(mload(mark), mload(add(mark, 0x20))), mload(add(mark, 0x40)))
            // Reclaim all three temporary nodes in O(1) by restoring the bump pointer.
            mstore(0x40, mark)
            afterReset := sub(mload(0x40), mark)
        }
    }
}

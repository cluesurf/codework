// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract MerkleVerify {
    function hashPair(bytes32 left, bytes32 right) public pure returns (bytes32) {
        return keccak256(abi.encodePacked(left, right));
    }

    function computeRoot(
        bytes32 leaf,
        bytes32[] calldata proof,
        uint256 index
    ) public pure returns (bytes32) {
        bytes32 current = leaf;
        uint256 cursor = index;
        for (uint256 level = 0; level < proof.length; level++) {
            if ((cursor & 1) == 0) {
                current = hashPair(current, proof[level]);
            } else {
                current = hashPair(proof[level], current);
            }
            cursor >>= 1;
        }
        return current;
    }

    function verify(
        bytes32 root,
        bytes32 leaf,
        bytes32[] calldata proof,
        uint256 index
    ) external pure returns (bool) {
        return computeRoot(leaf, proof, index) == root;
    }
}

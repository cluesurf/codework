// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

import "./code.sol";

contract MerkleVerifyTest {
    function testDepth4InclusionAndTamperDetection() external {
        MerkleVerify verifier = new MerkleVerify();

        bytes32[16] memory leaves;
        for (uint256 i = 0; i < 16; i++) {
            leaves[i] = keccak256(abi.encodePacked("leaf-", i));
        }

        bytes32[8] memory level1;
        for (uint256 i = 0; i < 8; i++) {
            level1[i] = verifier.hashPair(leaves[2 * i], leaves[2 * i + 1]);
        }

        bytes32[4] memory level2;
        for (uint256 i = 0; i < 4; i++) {
            level2[i] = verifier.hashPair(level1[2 * i], level1[2 * i + 1]);
        }

        bytes32[2] memory level3;
        level3[0] = verifier.hashPair(level2[0], level2[1]);
        level3[1] = verifier.hashPair(level2[2], level2[3]);

        bytes32 root = verifier.hashPair(level3[0], level3[1]);

        bytes32[] memory proof = new bytes32[](4);
        proof[0] = leaves[4];
        proof[1] = level1[3];
        proof[2] = level2[0];
        proof[3] = level3[1];

        require(verifier.verify(root, leaves[5], proof, 5), "valid leaf 5 must verify");
        require(!verifier.verify(root, leaves[6], proof, 5), "wrong leaf must fail");
        require(!verifier.verify(root, leaves[5], proof, 4), "wrong index must fail");

        proof[2] = bytes32(uint256(proof[2]) ^ 1);
        require(!verifier.verify(root, leaves[5], proof, 5), "tampered sibling must fail");
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

// Run with Solidity's built-in SMTChecker BMC:
// solc --model-checker-engine bmc --model-checker-targets assert bounded-model-finding.sol
contract AcyclicGraphCheck {
    uint8[4] public nextNode;

    function setEdges(uint8[4] calldata edges) external {
        for (uint256 i = 0; i < 4; i++) {
            require(edges[i] < 4, "node out of scope");
            nextNode[i] = edges[i];
        }
    }

    function checkAcyclic(uint8 start) external view {
        require(start < 4, "start out of scope");
        uint8 cur = nextNode[start];
        for (uint256 step = 0; step < 4; step++) {
            assert(cur != start);
            cur = nextNode[cur];
        }
    }
}

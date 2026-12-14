// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract CompoundAssignment {
    uint256[] public counts;
    uint256 public callCounter;

    constructor() {
        counts.push(10);
        counts.push(20);
    }

    function getIndex() internal returns (uint256) {
        callCounter += 1;
        return 1;
    }

    function bumpSlot() external returns (uint256 updatedSlot, uint256 calls) {
        counts[getIndex()] += 5;
        return (counts[1], callCounter);
    }
}

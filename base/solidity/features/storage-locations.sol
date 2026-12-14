// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract StorageLocations {
    uint256[] public scores;

    constructor() {
        scores.push(10);
    }

    function updatePersistent() external {
        uint256[] storage persistentRef = scores;
        persistentRef[0] = 99;
    }

    function previewCopy(uint256[] calldata input)
        external
        view
        returns (uint256 previewFirst, uint256 inputLength)
    {
        uint256[] memory scoresCopy = scores;
        scoresCopy[0] = 50;
        return (scoresCopy[0], input.length);
    }
}

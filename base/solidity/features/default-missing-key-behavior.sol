// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract DefaultMissingKey {
    mapping(string => uint256) public counts;

    function countWords(string[] calldata words) external {
        // Absent mapping keys default to 0 automatically with no pre-initialization.
        for (uint256 i = 0; i < words.length; i++) {
            counts[words[i]] += 1;
        }
    }

    function missingLookup() external view returns (uint256) {
        return counts["banana"];
    }
}

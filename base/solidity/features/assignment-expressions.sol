// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract AssignmentExpressions {
    function countLongWords(string[] calldata words) external pure returns (uint256 count) {
        uint256 len;
        for (uint256 i = 0; i < words.length; i++) {
            if ((len = bytes(words[i]).length) > 3) {
                count += 1;
            }
        }
    }
}

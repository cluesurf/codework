// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract EmptyStatements {
    function sumNonZero(uint256[] calldata items) external pure returns (uint256 total) {
        for (uint256 i = 0; i < items.length; i++) {
            if (items[i] == 0) {
            } else {
                total += items[i];
            }
        }
    }
}

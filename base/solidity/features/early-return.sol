// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract EarlyReturn {
    function first_even(int256[] calldata nums) external pure returns (int256) {
        for (uint256 i = 0; i < nums.length; i++) {
            if (nums[i] % 2 == 0) {
                return nums[i];
            }
        }
        return -1;
    }
}

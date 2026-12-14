// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract InlineAssembly {
    function addAsm(uint64 a, uint64 b) external pure returns (uint64 sum) {
        assembly {
            sum := add(a, b)
        }
    }
}

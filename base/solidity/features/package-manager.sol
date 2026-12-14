// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

// foundry.toml:
// [profile.default]
// name = "hello-demo"
// src = "src"
// out = "out"
// libs = ["lib"]
//
// Build package: forge build
contract HelloDemo {
    function packageName() external pure returns (string memory) {
        return "hello-demo";
    }
}

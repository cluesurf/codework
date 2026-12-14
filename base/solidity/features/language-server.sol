// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

// Nomic Foundation solidity-language-server provides LSP hover signatures
// `greet(string calldata name) external pure returns (string memory)` and go-to-definition.
contract GreeterLsp {
    function greet(string calldata name) external pure returns (string memory) {
        return string.concat("Hello, ", name, "!");
    }
}

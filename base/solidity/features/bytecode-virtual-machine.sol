// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

// Compile to portable EVM bytecode: solc --bin bytecode-virtual-machine.sol
// Any EVM node or VM runner loads and executes the emitted bytecode identically.
contract HelloEvm {
    function hello() external pure returns (string memory) {
        return "Hello, Ada!";
    }
}

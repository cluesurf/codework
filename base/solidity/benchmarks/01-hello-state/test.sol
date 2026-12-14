// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

import "./code.sol";

contract HelloStateTest {
    function testInitialGreeting() external {
        HelloState target = new HelloState("Hello, world!");
        bytes32 actualHash = keccak256(bytes(target.getGreeting()));
        bytes32 expectedHash = keccak256(bytes("Hello, world!"));
        require(actualHash == expectedHash, "greeting mismatch");
        require(target.getVersion() == 1, "version mismatch");
    }

    function testDeterministicReads() external {
        HelloState target = new HelloState("Hello, state!");
        string memory first = target.getGreeting();
        string memory second = target.getGreeting();
        require(keccak256(bytes(first)) == keccak256(bytes(second)), "non-deterministic state");
    }
}

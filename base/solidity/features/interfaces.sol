// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

interface IGreeter {
    function greet(string calldata name) external pure returns (string memory);
}

contract FriendlyGreeter is IGreeter {
    function greet(string calldata name) external pure override returns (string memory) {
        return string.concat("Hello, ", name, "!");
    }
}

contract GreeterClient {
    function welcomeAda(IGreeter greeter) external pure returns (string memory) {
        return greeter.greet("Ada");
    }
}

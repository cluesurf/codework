// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

// Format canonically with Foundry's official formatter: forge fmt
contract FormattedGreeter {
    function greet(string calldata name) external pure returns (string memory) {
        return string.concat("Hello, ", name, "!");
    }
}

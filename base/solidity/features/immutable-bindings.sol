// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ImmutableBindings {
    uint256 public immutable port;

    constructor() {
        port = 8080;
    }

    function nextPort() external view returns (uint256) {
        // Attempting `port = 9090;` here fails at compile time.
        return port + 1;
    }
}

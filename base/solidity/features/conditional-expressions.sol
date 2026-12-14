// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ConditionalExpressions {
    function classify(int256 temp) external pure returns (string memory) {
        string memory tier = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold");
        return tier;
    }
}

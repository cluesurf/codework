// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract HigherOrderFunctions {
    function applyTwice(
        function(uint256) pure returns (uint256) fn,
        uint256 value
    ) internal pure returns (uint256) {
        return fn(fn(value));
    }

    function addThree(uint256 x) internal pure returns (uint256) {
        return x + 3;
    }

    function doubleValue(uint256 x) internal pure returns (uint256) {
        return x * 2;
    }

    function demo() external pure returns (uint256 first, uint256 second) {
        first = applyTwice(addThree, 4);
        second = applyTwice(doubleValue, 3);
    }
}

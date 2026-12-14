// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract IncrementOperators {
    function stepCounter() external pure returns (uint256 beforeInc, uint256 afterInc, uint256 finalValue) {
        uint256 counter = 5;
        beforeInc = counter++;
        afterInc = ++counter;
        finalValue = counter;
    }
}

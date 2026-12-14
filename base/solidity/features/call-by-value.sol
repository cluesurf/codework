// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract CallByValue {
    function addTenLocally(uint256 amount) public pure returns (uint256) {
        amount = amount + 10;
        return amount;
    }

    function verifyCopySemantics() external pure returns (uint256 returnedValue, uint256 callerPrice) {
        uint256 price = 50;
        returnedValue = addTenLocally(price);
        callerPrice = price;
    }
}

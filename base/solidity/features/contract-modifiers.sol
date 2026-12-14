// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract OwnedFeeSchedule {
    address public immutable owner;
    uint256 public fee;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner may call");
        _;
    }

    function setFee(uint256 newFee) external onlyOwner {
        fee = newFee;
    }
}

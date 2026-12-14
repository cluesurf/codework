// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract Vault {
    uint256 public balance;

    function deposit() external payable {
        balance += msg.value;
    }

    // Non-payable functions reject any call sending nonzero wei automatically.
    function ping() external pure returns (uint256) {
        return 1;
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract SpeculativeRollback {
    uint256 public total = 10;

    function applySpeculative(bool shouldCommit) external {
        total += 5;
        require(shouldCommit, "guard failed; rollback state write");
    }

    function runSpeculativeUpdate(bool shouldCommit) external returns (uint256) {
        try this.applySpeculative(shouldCommit) {
        } catch {
            // Reverted external call atomically rolls total back to 10.
        }
        return total;
    }
}

// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract GasMetering {
    function spin(uint256 n) external pure returns (uint256 acc) {
        for (uint256 i = 0; i < n; i++) {
            acc += i;
        }
    }

    function runMetered(uint256 n, uint256 gasBudget)
        external
        view
        returns (bool ok, uint256 result, uint256 remainingGas)
    {
        try this.spin{gas: gasBudget}(n) returns (uint256 out) {
            return (true, out, gasleft());
        } catch {
            return (false, 0, 0);
        }
    }
}

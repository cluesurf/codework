// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract BlockScope {
    function blockScopeDemo() external pure returns (uint256 innerTotal, uint256 outerTotal) {
        uint256 total = 10;
        {
            uint256 total = 25;
            innerTotal = total;
        }
        outerTotal = total;
    }
}

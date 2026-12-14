// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract FirstClassFunctions {
    function addOne(uint256 x) internal pure returns (uint256) {
        return x + 1;
    }

    function square(uint256 x) internal pure returns (uint256) {
        return x * x;
    }

    function applyAll(
        function(uint256) pure returns (uint256)[2] memory fns,
        uint256 value
    ) internal pure returns (uint256) {
        for (uint256 i = 0; i < fns.length; i++) {
            value = fns[i](value);
        }
        return value;
    }

    function runPipeline() external pure returns (uint256) {
        function(uint256) pure returns (uint256)[2] memory ops;
        ops[0] = addOne;
        ops[1] = square;
        return applyAll(ops, 3);
    }
}

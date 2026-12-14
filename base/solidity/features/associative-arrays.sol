// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract AssociativeArrays {
    mapping(string => uint256) private scores;

    constructor() {
        scores["ada"] = 95;
        scores["lin"] = 88;
        scores["sam"] = 91;
    }

    function updateAndLookup() external returns (uint256 linScore, uint256 adaScore) {
        scores["lin"] = 92;
        return (scores["lin"], scores["ada"]);
    }
}

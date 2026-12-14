// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ZeroInitDefaults {
    struct Metrics {
        uint256 count;
        uint256 ratio;
        bool active;
        string label;
    }

    function defaultMetrics()
        external
        pure
        returns (uint256 count, uint256 ratio, bool active, string memory label)
    {
        Metrics memory m;
        return (m.count, m.ratio, m.active, m.label);
    }
}

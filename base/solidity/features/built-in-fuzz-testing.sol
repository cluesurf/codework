// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

// Run with Foundry's native fuzzer: forge test --fuzz-runs 100
contract ParsePortFuzzTest {
    function parsePort(bytes calldata data) public pure returns (uint16 port, bool valid) {
        if (data.length == 0 || data.length > 5) return (0, false);
        uint256 acc = 0;
        for (uint256 i = 0; i < data.length; i++) {
            uint8 ch = uint8(data[i]);
            if (ch < 48 || ch > 57) return (0, false);
            acc = acc * 10 + (ch - 48);
            if (acc > 65535) return (0, false);
        }
        return (uint16(acc), true);
    }

    function testFuzz_parsePort(bytes calldata data) public pure {
        (uint16 port, bool valid) = parsePort(data);
        if (!valid) {
            assert(port == 0);
        }
    }
}

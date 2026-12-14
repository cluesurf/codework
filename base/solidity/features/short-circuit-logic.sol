// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ShortCircuitLogic {
    uint256 public probeCount;

    function safeDivides(uint256 divisor, uint256 dividend) public pure returns (bool) {
        return divisor != 0 && (dividend % divisor == 0);
    }

    function probeSideEffect() internal returns (bool) {
        probeCount += 1;
        return true;
    }

    function verifyShortCircuit() external returns (bool divOk, bool orOk, uint256 probes) {
        divOk = safeDivides(0, 10);
        orOk = true || probeSideEffect();
        probes = probeCount;
    }
}

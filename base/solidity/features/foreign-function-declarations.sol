// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

// External contract ABI declarations bind foreign bytecode implementations by address.
interface IMathLib {
    function c_abs(int32 value) external pure returns (int32);
}

contract ForeignCallClient {
    IMathLib public immutable mathLib;

    constructor(address mathLibAddress) {
        mathLib = IMathLib(mathLibAddress);
    }

    function testAbs() external view returns (int32 first, int32 second) {
        first = mathLib.c_abs(-42);
        second = mathLib.c_abs(17);
    }
}

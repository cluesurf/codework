// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

// User-defined value types scaled to tenths of a degree (1000 == 100.0).
type Celsius is int256;
type Fahrenheit is int256;

contract TemperatureCheck {
    function isBoiling(Celsius temp) public pure returns (bool) {
        return Celsius.unwrap(temp) >= 1000;
    }

    function verifyBoiling() external pure returns (bool) {
        Celsius boiling = Celsius.wrap(1000);
        // Passing raw 1000 or Fahrenheit.wrap(1000) is a compile-time type error.
        return isBoiling(boiling);
    }
}

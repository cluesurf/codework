// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ExponentiationOperator {
    function evaluatePowers()
        external
        pure
        returns (uint256 rightAssoc, uint256 threePowFour, int256 negBase, int256 negPower)
    {
        rightAssoc = uint256(2) ** 3 ** 2;   // 2 ** (3 ** 2) == 512
        threePowFour = uint256(3) ** 4;      // 81
        negBase = (-2) ** 2;                 // 4 (unary '-' binds tighter than '**')
        negPower = -int256(uint256(2) ** 2); // -4
    }
}

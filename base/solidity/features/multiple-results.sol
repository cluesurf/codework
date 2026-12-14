// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract MultipleResults {
    function divmod(uint256 dividend, uint256 divisor)
        public
        pure
        returns (uint256 quotient, uint256 remainder)
    {
        quotient = dividend / divisor;
        remainder = dividend % divisor;
    }

    function demo() external pure returns (uint256, uint256) {
        return divmod(17, 5);
    }
}

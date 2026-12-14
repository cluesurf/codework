// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ArrayLiterals {
    function inspectPrimes() external pure returns (uint256 count, uint256 first, uint256 last) {
        uint256[5] memory primes = [uint256(2), 3, 5, 7, 11];
        return (primes.length, primes[0], primes[primes.length - 1]);
    }
}

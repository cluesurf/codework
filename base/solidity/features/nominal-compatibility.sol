// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract NominalCompatibility {
    struct Account {
        uint256 id;
    }

    struct Customer {
        uint256 id;
    }

    function closeAccount(Account memory account) public pure returns (string memory) {
        bytes1 digit = bytes1(uint8(48 + (account.id % 10)));
        return string.concat("closed-", string(abi.encodePacked(digit)));
    }

    function demo() external pure returns (string memory) {
        // Passing Customer({id: 1}) to closeAccount is rejected at compile time.
        return closeAccount(Account({id: 1}));
    }
}

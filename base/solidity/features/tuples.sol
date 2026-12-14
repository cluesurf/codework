// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract TupleWorkaround {
    // Solidity supports ephemeral tuple returns and destructuring without a named struct.
    function makePair() public pure returns (string memory, uint256) {
        return ("Ada", 1843);
    }

    function unpackPair() external pure returns (string memory first, uint256 second) {
        (first, second) = makePair();
    }
}

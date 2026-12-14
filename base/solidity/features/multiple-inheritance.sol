// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract Printable {
    function printLabel() external pure returns (string memory) {
        return "label";
    }
}

contract Serializable {
    function toBytes() external pure returns (bytes memory) {
        return hex"0102";
    }
}

contract Document is Printable, Serializable {}

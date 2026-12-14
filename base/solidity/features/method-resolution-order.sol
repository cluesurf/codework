// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract Base {
    function trace() public pure virtual returns (string memory) {
        return "Base";
    }
}

contract Right is Base {
    function trace() public pure virtual override returns (string memory) {
        return string.concat("Right,", super.trace());
    }
}

contract Left is Base {
    function trace() public pure virtual override returns (string memory) {
        return string.concat("Left,", super.trace());
    }
}

// Solidity C3 linearization lists bases from most-base-like to most-derived:
// MRO for Child is [Child, Left, Right, Base], visiting Base once.
contract Child is Right, Left {
    function trace() public pure override(Right, Left) returns (string memory) {
        return string.concat("Child,", super.trace());
    }
}

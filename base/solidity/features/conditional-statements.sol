// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ConditionalStatements {
    string[] public log;

    function record_sign(int256 n) external {
        if (n > 0) {
            log.push("pos");
        } else if (n == 0) {
            log.push("zero");
        } else {
            log.push("neg");
        }
    }
}

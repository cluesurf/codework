// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

import {parse as parseJson} from "./JsonParser.sol";
import {parse as parseToml} from "./TomlParser.sol";

contract ConfigParsers {
    function parseBoth() external pure returns (string memory jsonOut, string memory tomlOut) {
        jsonOut = parseJson("{}");
        tomlOut = parseToml("a = 1");
    }
}

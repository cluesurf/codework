// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

library Csv {
    function format(string[] memory fields) internal pure returns (string memory) {
        return string.concat(fields[0], ",", fields[1]);
    }
}

library Tsv {
    function format(string[] memory fields) internal pure returns (string memory) {
        return string.concat(fields[0], "\t", fields[1]);
    }
}

contract DelimiterDemo {
    function formatBoth() external pure returns (string memory csvOut, string memory tsvOut) {
        string[] memory fields = new string[](2);
        fields[0] = "a";
        fields[1] = "b";
        csvOut = Csv.format(fields);
        tsvOut = Tsv.format(fields);
    }
}

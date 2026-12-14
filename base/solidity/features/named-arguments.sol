// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract NamedArguments {
    function connect(string memory host, uint16 port, bool tls)
        public
        pure
        returns (string memory)
    {
        string memory scheme = tls ? "https" : "http";
        return string.concat(scheme, "://", host, ":", toDecimal(port));
    }

    function demo() external pure returns (string memory) {
        return connect({tls: true, port: 443, host: "example.com"});
    }

    function toDecimal(uint256 n) internal pure returns (string memory) {
        if (n == 0) return "0";
        uint256 len;
        for (uint256 t = n; t > 0; t /= 10) len += 1;
        bytes memory buf = new bytes(len);
        for (uint256 i = len; i > 0; i--) {
            buf[i - 1] = bytes1(uint8(48 + (n % 10)));
            n /= 10;
        }
        return string(buf);
    }
}

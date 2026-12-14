// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract RecordsDemo {
    struct Book {
        string title;
        uint256 pages;
    }

    function summarizeBook() external pure returns (string memory) {
        Book memory book = Book({title: "SICP", pages: 657});
        return string.concat(book.title, " (", toDecimal(book.pages), " pages)");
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

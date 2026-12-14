// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract ExceptionsDemo {
    error NonPositiveInput();

    function parsePositive(string calldata text) external pure returns (uint256 value) {
        bytes memory raw = bytes(text);
        if (raw.length == 0 || raw[0] == "-") revert NonPositiveInput();
        for (uint256 i = 0; i < raw.length; i++) {
            uint8 ch = uint8(raw[i]);
            if (ch < 48 || ch > 57) revert NonPositiveInput();
            value = value * 10 + (ch - 48);
        }
        if (value == 0) revert NonPositiveInput();
    }

    function safePositive(string calldata text) external view returns (uint256) {
        try this.parsePositive(text) returns (uint256 parsed) {
            return parsed;
        } catch {
            return 0;
        }
    }
}

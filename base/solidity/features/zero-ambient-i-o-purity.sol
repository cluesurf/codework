// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

// Solidity has no ambient filesystem, network, or OS clock primitives anywhere in the language.
contract PureNormalizer {
    function normalize_name(string calldata input) external pure returns (string memory) {
        bytes memory src = bytes(input);
        uint256 start = 0;
        uint256 stop = src.length;
        while (start < stop && src[start] == 0x20) start += 1;
        while (stop > start && src[stop - 1] == 0x20) stop -= 1;

        bytes memory out = new bytes(stop - start);
        for (uint256 i = start; i < stop; i++) {
            uint8 b = uint8(src[i]);
            if (b >= 65 && b <= 90) b += 32;
            out[i - start] = bytes1(b);
        }
        return string(out);
    }
}

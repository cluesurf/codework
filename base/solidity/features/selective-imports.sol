// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

import {min, max} from "./Stats.sol";

contract SelectiveImportDemo {
    function rangeBounds() external pure returns (int256 low, int256 high) {
        low = min(3, 7);
        high = max(3, 7);
        // Referencing abs(-3) here fails to compile because abs was not imported.
    }
}

<?php

declare(strict_types=1);

namespace Stats {
    function min(int $left, int $right): int { return $left < $right ? $left : $right; }
    function max(int $left, int $right): int { return $left > $right ? $left : $right; }
    function abs(int $value): int { return $value < 0 ? -$value : $value; }
}

namespace App {
    use function Stats\min;
    use function Stats\max;

    // Only Stats\min and Stats\max are imported; Stats\abs stays out of scope.
    echo min(3, 7) . PHP_EOL;
    echo max(3, 7) . PHP_EOL;
}

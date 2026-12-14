<?php

declare(strict_types=1);

namespace Csv {
    /** @param list<string> $values */
    function format(array $values): string
    {
        return implode(',', $values);
    }
}

namespace Tsv {
    /** @param list<string> $values */
    function format(array $values): string
    {
        return implode("\t", $values);
    }
}

namespace {
    echo Csv\format(['a', 'b']) . PHP_EOL;
    echo Tsv\format(['a', 'b']) . PHP_EOL;
}

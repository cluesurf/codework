<?php

declare(strict_types=1);

function buildPoem(): string
{
    return <<<'POEM'
        first
          second
        POEM;
}

$poem = buildPoem();
echo json_encode(explode("\n", $poem)) . PHP_EOL;
echo (str_starts_with($poem, 'first') ? 'true' : 'false') . PHP_EOL;

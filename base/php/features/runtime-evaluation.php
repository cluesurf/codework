<?php

declare(strict_types=1);

function evaluateExpression(string $expression): int|float
{
    return eval("return {$expression};");
}

echo evaluateExpression('6 * 7') . PHP_EOL;
echo evaluateExpression('10 + 5 * 2') . PHP_EOL;

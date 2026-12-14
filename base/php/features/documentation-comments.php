<?php

declare(strict_types=1);

/**
 * Doubles an integer value.
 *
 * @param int $number Input integer to double.
 * @return int Twice the supplied integer.
 */
function double(int $number): int
{
    return $number * 2;
}

$docComment = (new ReflectionFunction('double'))->getDocComment();
echo double(6) . PHP_EOL;
echo ($docComment !== false ? 'documented' : 'missing') . PHP_EOL;

<?php

declare(strict_types=1);

final class Node
{
    public function __construct(public int $value) {}
}

function isSameIdentity(object $left, object $right): bool
{
    return $left === $right;
}

$first = new Node(1);
$second = new Node(1);
$same = $first;

echo ($first == $second ? 'true' : 'false') . PHP_EOL;
echo (isSameIdentity($first, $same) ? 'true' : 'false') . PHP_EOL;
echo (isSameIdentity($first, $second) ? 'true' : 'false') . PHP_EOL;

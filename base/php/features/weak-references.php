<?php

declare(strict_types=1);

final readonly class Node
{
    public function __construct(public string $label) {}
}

$strong = new Node('cache');
$weakNode = WeakReference::create($strong);

echo ($weakNode->get()?->label ?? 'none') . PHP_EOL;

$strong = null;
echo ($weakNode->get()?->label ?? 'none') . PHP_EOL;

<?php

declare(strict_types=1);

final class GraphNode
{
    public ?GraphNode $next = null;

    public function __construct(public string $value) {}
}

$head = new GraphNode('head');
$head->next = new GraphNode('middle');
$head->next->next = new GraphNode('tail');

$orphanA = new GraphNode('orphanA');
$orphanB = new GraphNode('orphanB');
$orphanA->next = $orphanB;
$orphanB->next = $orphanA;
$weakA = WeakReference::create($orphanA);
$weakB = WeakReference::create($orphanB);

unset($orphanA, $orphanB);
gc_collect_cycles();

echo $head->next->next->value . PHP_EOL;
echo ($weakA->get() === null && $weakB->get() === null ? 'reclaimed' : 'alive') . PHP_EOL;

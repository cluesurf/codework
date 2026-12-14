<?php

declare(strict_types=1);

final class CycleNode
{
    public static int $reclaimedCount = 0;
    public ?CycleNode $next = null;

    public function __destruct()
    {
        self::$reclaimedCount += 1;
    }
}

$a = new CycleNode();
$b = new CycleNode();
$a->next = $b;
$b->next = $a;

unset($a, $b);
gc_collect_cycles();
echo CycleNode::$reclaimedCount . PHP_EOL;

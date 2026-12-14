<?php

declare(strict_types=1);

final class ResourceHandle
{
    /** @var list<string> */
    public static array $cleanupLog = [];

    public function __destruct()
    {
        self::$cleanupLog[] = 'released';
    }
}

$handle = new ResourceHandle();
$handle = null;
gc_collect_cycles();

echo json_encode(ResourceHandle::$cleanupLog) . PHP_EOL;

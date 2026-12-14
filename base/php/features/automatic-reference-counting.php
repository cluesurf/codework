<?php

declare(strict_types=1);

final class TrackedBuffer
{
    /** @var list<string> */
    public static array $log = [];

    public function __construct(private string $label) {}

    public function __destruct()
    {
        self::$log[] = "deinit:{$this->label}";
    }
}

$first = new TrackedBuffer('alpha');
$second = $first;

$first = null;
echo json_encode(TrackedBuffer::$log) . PHP_EOL;

$second = null;
echo json_encode(TrackedBuffer::$log) . PHP_EOL;

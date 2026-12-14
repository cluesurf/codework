<?php

declare(strict_types=1);

final class RecordProxy
{
    /** @var list<string> */
    public array $accessedKeys = [];

    /** @param array<string, mixed> $target */
    public function __construct(private array $target) {}

    public function __get(string $key): mixed
    {
        $this->accessedKeys[] = $key;
        return array_key_exists($key, $this->target)
            ? $this->target[$key]
            : "missing:{$key}";
    }
}

$proxy = new RecordProxy(['host' => 'db']);
echo $proxy->host . PHP_EOL;
echo $proxy->port . PHP_EOL;
echo json_encode($proxy->accessedKeys) . PHP_EOL;

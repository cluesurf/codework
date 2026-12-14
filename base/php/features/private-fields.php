<?php

declare(strict_types=1);

final class SecretCounter
{
    private int $count = 0;

    public function next(): int
    {
        $this->count += 1;
        return $this->count;
    }
}

$counter = new SecretCounter();
echo $counter->next() . PHP_EOL;
echo $counter->next() . PHP_EOL;
// Reading $counter->count outside SecretCounter raises an Error.

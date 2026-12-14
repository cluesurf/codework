<?php

declare(strict_types=1);

final class DynamicProxy
{
    /** @param list<mixed> $arguments */
    public function __call(string $methodName, array $arguments): string
    {
        $joined = implode(', ', array_map('strval', $arguments));
        return "called:{$methodName}({$joined})";
    }
}

$proxy = new DynamicProxy();
echo $proxy->fetchUser(42) . PHP_EOL;
echo $proxy->ping() . PHP_EOL;

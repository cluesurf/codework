<?php

declare(strict_types=1);

final class BankAccount
{
    public function __construct(
        public readonly string $owner,
        public int $balance,
    ) {}

    public function deposit(int $amount): int
    {
        $this->balance += $amount;
        return $this->balance;
    }
}

$alice = new BankAccount('Alice', 100);
$bob = new BankAccount('Bob', 20);

echo $alice->deposit(50) . PHP_EOL;
echo $bob->balance . PHP_EOL;

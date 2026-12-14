<?php

declare(strict_types=1);

class TokenIssuer
{
    final public function algorithm(): string
    {
        return 'SHA-256';
    }

    public function label(): string
    {
        return 'default';
    }
}

final class CustomIssuer extends TokenIssuer
{
    // Overriding algorithm() here fails at compile time because it is final.
    public function label(): string
    {
        return 'custom';
    }
}

$issuer = new CustomIssuer();
echo $issuer->algorithm() . ' (' . $issuer->label() . ')' . PHP_EOL;

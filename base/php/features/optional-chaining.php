<?php

declare(strict_types=1);

final readonly class Profile
{
    public function __construct(public string $city) {}
}

final readonly class User
{
    public function __construct(public ?Profile $profile = null) {}
}

function cityOf(?User $user): string
{
    return $user?->profile?->city ?? 'unknown';
}

echo cityOf(new User(new Profile('Berkeley'))) . PHP_EOL;
echo cityOf(new User()) . PHP_EOL;

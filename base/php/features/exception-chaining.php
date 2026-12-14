<?php

declare(strict_types=1);

namespace Configuration;

final class ParseError extends \RuntimeException {}
final class ConfigError extends \RuntimeException {}

function loadConfigPort(string $text): int
{
    try {
        $value = filter_var($text, FILTER_VALIDATE_INT);
        if ($value === false) {
            throw new ParseError("Not an integer: {$text}");
        }
        return $value;
    } catch (ParseError $cause) {
        throw new ConfigError("Invalid port: {$text}", 0, $cause);
    }
}

echo loadConfigPort('8080') . PHP_EOL;
try {
    loadConfigPort('abc');
} catch (ConfigError $error) {
    echo $error::class . ' -> ' . $error->getPrevious()::class . PHP_EOL;
}

<?php

declare(strict_types=1);

// Zend Engine compiles PHP source to opcodes cached by OPcache:
// php -d opcache.enable_cli=1 -d opcache.file_cache=/tmp/opcache hello.php
function hello(): void
{
    echo 'Hello, Ada!' . PHP_EOL;
}

hello();

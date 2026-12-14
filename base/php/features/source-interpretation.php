<?php

declare(strict_types=1);

// Execute directly from source without any prior compile or link command: php hello.php
function hello(): void
{
    echo 'Hello, Ada!' . PHP_EOL;
}

hello();

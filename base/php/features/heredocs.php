<?php

declare(strict_types=1);

$sql = <<<SQL
SELECT id
FROM users
SQL;

$lines = explode("\n", $sql);
echo json_encode($lines) . PHP_EOL;
echo (str_contains($sql, 'SQL') ? 'true' : 'false') . PHP_EOL;

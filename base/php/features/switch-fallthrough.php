<?php

declare(strict_types=1);

/** @return list<string> */
function permissions(string $role): array
{
    $granted = [];
    switch ($role) {
        case 'admin':
            $granted[] = 'delete';
        case 'editor':
            $granted[] = 'write';
        case 'viewer':
            $granted[] = 'read';
            break;
    }
    return $granted;
}

echo json_encode(permissions('admin')) . PHP_EOL;
echo json_encode(permissions('viewer')) . PHP_EOL;

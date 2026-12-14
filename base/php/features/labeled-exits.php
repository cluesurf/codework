<?php

declare(strict_types=1);

/**
 * PHP exits nested loops in one step with a numeric depth argument on break.
 *
 * @param list<list<int>> $grid
 * @return array{int, int}
 */
function findInGrid(array $grid, int $target): array
{
    $found = [-1, -1];
    foreach ($grid as $rowIndex => $row) {
        foreach ($row as $columnIndex => $cell) {
            if ($cell === $target) {
                $found = [$rowIndex, $columnIndex];
                break 2;
            }
        }
    }
    return $found;
}

echo json_encode(findInGrid([[1, 2, 3], [4, 5, 6]], 5)) . PHP_EOL;
echo json_encode(findInGrid([[1, 2], [3, 4]], 9)) . PHP_EOL;

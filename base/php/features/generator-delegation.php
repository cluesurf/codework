<?php

declare(strict_types=1);

/** @return Generator<int, int> */
function inner(): Generator
{
    yield 1;
    yield 2;
}

/** @return Generator<int, int> */
function allItems(): Generator
{
    yield 0;
    yield from inner();
    yield 3;
}

echo json_encode(iterator_to_array(allItems(), false)) . PHP_EOL;

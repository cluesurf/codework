<?php

declare(strict_types=1);

final readonly class Book
{
    public function __construct(
        public string $title,
        public int $pages,
    ) {}

    public function summary(): string
    {
        return "{$this->title} ({$this->pages} pages)";
    }
}

$book = new Book(title: 'SICP', pages: 657);
echo $book->summary() . PHP_EOL;

<?php

declare(strict_types=1);

trait Summarizable
{
    abstract public function title(): string;

    public function summary(): string
    {
        return "Article: {$this->title()}";
    }
}

final readonly class Article
{
    use Summarizable;

    public function __construct(private string $heading) {}

    public function title(): string
    {
        return $this->heading;
    }
}

echo (new Article('Notes'))->summary() . PHP_EOL;

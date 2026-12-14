<?php

declare(strict_types=1);

final readonly class Tainted {
    public function __construct(public string $value) {}
    public function append(string $suffix): self { return new self($this->value . $suffix); }
}

/** @psalm-taint-escape shell */
function allowAlnum(Tainted $input): string {
    if (!ctype_alnum($input->value)) {
        throw new InvalidArgumentException('invalid input');
    }
    return $input->value;
}

/** @psalm-taint-sink shell $command */
function execShell(Tainted|string $command): string {
    if ($command instanceof Tainted) {
        throw new RuntimeException('taint violation blocked');
    }
    return "allowed:{$command}";
}

$userInput = (new Tainted('report'))->append('42');
try {
    echo execShell($userInput) . PHP_EOL;
} catch (RuntimeException $error) {
    echo $error->getMessage() . PHP_EOL;
}
echo execShell(allowAlnum($userInput)) . PHP_EOL;

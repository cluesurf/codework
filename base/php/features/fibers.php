<?php

declare(strict_types=1);

/** @return list<string> */
function runTwoStepFiber(): array
{
    $fiber = new Fiber(static function (): void {
        Fiber::suspend('step1');
        Fiber::suspend('step2');
    });

    return [
        $fiber->start(),
        $fiber->resume(),
    ];
}

echo json_encode(runTwoStepFiber()) . PHP_EOL;

<?php

declare(strict_types=1);

/** @param list<string> $commands */
function runReplSession(array $commands): string
{
    $descriptors = [0 => ['pipe', 'r'], 1 => ['pipe', 'w'], 2 => ['pipe', 'w']];
    $process = proc_open(['php', '-a'], $descriptors, $pipes);
    foreach ($commands as $command) {
        fwrite($pipes[0], $command . PHP_EOL);
    }
    fwrite($pipes[0], 'exit;' . PHP_EOL);
    fclose($pipes[0]);
    $output = trim((string) stream_get_contents($pipes[1]));
    fclose($pipes[1]);
    fclose($pipes[2]);
    proc_close($process);
    $lines = array_values(array_filter(array_map('trim', explode(PHP_EOL, $output))));
    return end($lines) ?: '';
}

echo runReplSession(['$x = 21;', 'echo $x * 2 . PHP_EOL;']) . PHP_EOL;

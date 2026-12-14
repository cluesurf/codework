<?php

declare(strict_types=1);

// Run with Zend OPcache tracing JIT:
// php -d opcache.enable_cli=1 -d opcache.jit=tracing -d opcache.jit_buffer_size=64M jit-sum.php
function sumStep(int $limit): int
{
    $total = 0;
    for ($value = 1; $value <= $limit; $value++) {
        $total += $value;
    }
    return $total;
}

function jitTierReport(): string
{
    $status = function_exists('opcache_get_status') ? opcache_get_status(false) : false;
    $jit = is_array($status) ? ($status['jit'] ?? null) : null;
    if (is_array($jit) && !empty($jit['enabled'])) {
        return !empty($jit['on']) ? 'native jit active' : 'jit enabled (warming up)';
    }
    return 'interpreter (enable opcache.jit=tracing)';
}

echo sumStep(100_000) . PHP_EOL;
echo jitTierReport() . PHP_EOL;

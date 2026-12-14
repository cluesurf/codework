<?php

declare(strict_types=1);

// Run with: php -d ffi.enable=true foreign-function-declarations.php
$libc = PHP_OS_FAMILY === 'Darwin' ? 'libSystem.B.dylib' : 'libc.so.6';
$ffi = FFI::cdef('int abs(int value);', $libc);

echo $ffi->abs(-42) . PHP_EOL;
echo $ffi->abs(17) . PHP_EOL;

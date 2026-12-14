<?php
function fib(int $n): array {
    $a = 0; $b = 1; $out = [];
    for ($i = 0; $i < $n; $i++) { $out[] = $a; [$a, $b] = [$b, $a + $b]; }
    return $out;
}
function fact(int $n): int {
    return $n <= 1 ? 1 : $n * fact($n - 1);
}

echo "Hello, World! - Rayyan Anwar\n";
echo "Fibonacci(10): " . implode(" ", fib(10)) . "\n";
echo "Factorial(5): " . fact(5) . "\n";

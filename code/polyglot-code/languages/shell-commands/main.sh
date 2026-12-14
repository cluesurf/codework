#!/usr/bin/env bash
fact() { local n=$1; if (( n <= 1 )); then echo 1; else echo $(( n * $(fact $((n - 1))) )); fi; }

echo "Hello, World! - Rayyan Anwar"
a=0; b=1; out=()
for _ in {1..10}; do out+=("$a"); t=$((a + b)); a=$b; b=$t; done
echo "Fibonacci(10): ${out[*]}"
echo "Factorial(5): $(fact 5)"

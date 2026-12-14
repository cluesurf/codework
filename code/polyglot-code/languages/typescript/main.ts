function fib(n: number): number[] {
  const out: number[] = [];
  let a = 0, b = 1;
  for (let i = 0; i < n; i++) { out.push(a); [a, b] = [b, a + b]; }
  return out;
}
function fact(n: number): number {
  return n <= 1 ? 1 : n * fact(n - 1);
}

console.log("Hello, World! - Rayyan Anwar");
console.log("Fibonacci(10): " + fib(10).join(" "));
console.log("Factorial(5): " + fact(5));

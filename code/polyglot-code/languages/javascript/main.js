const fib = (n) => {
  const out = [];
  let [a, b] = [0, 1];
  for (let i = 0; i < n; i++) { out.push(a); [a, b] = [b, a + b]; }
  return out;
};
const fact = (n) => (n <= 1 ? 1 : n * fact(n - 1));

console.log("Hello, World! - Rayyan Anwar");
console.log("Fibonacci(10): " + fib(10).join(" "));
console.log("Factorial(5): " + fact(5));

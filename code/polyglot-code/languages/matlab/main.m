% Works in MATLAB and GNU Octave
1;
function main()
  disp('Hello, World! - Rayyan Anwar');
  a = 0; b = 1; out = zeros(1, 10);
  for i = 1:10
    out(i) = a;
    t = a + b; a = b; b = t;
  end
  fprintf('Fibonacci(10): %s\n', strtrim(sprintf('%d ', out)));
  fprintf('Factorial(5): %d\n', factorial(5));
end
main();

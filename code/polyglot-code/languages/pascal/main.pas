program Demo;

function Fact(n: Integer): Int64;
begin
  if n <= 1 then Fact := 1 else Fact := n * Fact(n - 1);
end;

var
  i: Integer;
  a, b, t: Int64;
begin
  WriteLn('Hello, World! - Rayyan Anwar');
  Write('Fibonacci(10):');
  a := 0; b := 1;
  for i := 1 to 10 do
  begin
    Write(' ', a);
    t := a + b; a := b; b := t;
  end;
  WriteLn;
  WriteLn('Factorial(5): ', Fact(5));
end.

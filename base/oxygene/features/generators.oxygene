namespace GeneratorsDemo;

uses
  System.Linq;

method Fibonacci: sequence of Integer; iterator;
begin
  var a := 0;
  var b := 1;
  loop begin
    yield a;
    var next := a + b;
    a := b;
    b := next;
  end;
end;

method FirstSix: array of Integer;
begin
  exit Fibonacci.Take(6).ToArray;
end;

end.

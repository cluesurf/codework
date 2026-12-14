namespace ThreadsDemo;

uses
  System.Threading;

method ParallelSum: Integer;
begin
  var sumA := 0;
  var sumB := 0;
  var t1 := new Thread(() -> begin for each x in [1, 2, 3] do sumA := sumA + x; end);
  var t2 := new Thread(() -> begin for each x in [4, 5, 6] do sumB := sumB + x; end);
  t1.Start; t2.Start;
  t1.Join; t2.Join;
  exit sumA + sumB;
end;

end.

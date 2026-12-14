define macro repeat
  { repeat ?n:expression times do ?body:body end }
    => { for (step from 1 to ?n) ?body end }
end macro;

define function count-three () => (total :: <integer>)
  let total = 0;
  repeat 3 times do
    total := total + 1;
  end;
  total
end function;

count-three(); // 3

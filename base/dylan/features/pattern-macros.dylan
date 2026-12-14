define macro unless
  { unless (?cond:expression) ?body:body end }
    => { if (~(?cond)) ?body end }
end macro;

define function demo-unless () => (total :: <integer>)
  let total = 0;
  unless (#f)
    total := 99;
  end;
  unless (#t)
    total := 0;
  end;
  total
end function;

demo-unless(); // 99

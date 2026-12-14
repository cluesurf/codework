define function make-adder (step :: <integer>) => (fn :: <function>)
  method (x :: <integer>) => (sum :: <integer>)
    x + step
  end method
end function;

let add-five = make-adder(5);
add-five(7); // 12

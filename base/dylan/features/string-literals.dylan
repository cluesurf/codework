define function check-greeting () => (ends-with-lf :: <boolean>, count :: <integer>)
  let greeting = "Hello, \"world\"\n";
  values(greeting.last == '\n', greeting.size)
end function;

check-greeting(); // #t, 15

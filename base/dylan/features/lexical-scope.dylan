define constant $base = 10;

define function add-base (x :: <integer>) => (result :: <integer>)
  x + $base
end function;

define function caller () => (result :: <integer>)
  let $base = 100;
  add-base(5)
end function;

caller(); // 15

define macro swap
  { swap(?a:name, ?b:name) }
    => { let temp = ?a;
         ?a := ?b;
         ?b := temp; }
end macro;

define function test-swap () => (first :: <integer>, second :: <integer>)
  let temp = 1;
  let other = 2;
  swap(temp, other);
  values(temp, other)
end function;

test-swap(); // 2, 1

comment Token-level POP-2 macro expands before compilation;
macro max_value;
  vars a b;
  itemread() -> a;
  itemread() -> b;
  [% 'if', a, '>', b, 'then', a, 'else', b, 'close' %]
end;

max_value 10 25 =>
max_value (3 + 4) 6 =>

define function parity-label (n :: <integer>) => (label :: <string>)
  let label = if (even?(n)) "even" else "odd" end if;
  label
end function;

parity-label(4); // "even"
parity-label(7); // "odd"

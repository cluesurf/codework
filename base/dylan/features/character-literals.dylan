define function scalar-codes () => (a-code :: <integer>, omega-code :: <integer>)
  let letter :: <character> = 'A';
  let omega :: <character> = 'Ω';
  values(as(<integer>, letter), as(<integer>, omega))
end function;

scalar-codes(); // 65, 937

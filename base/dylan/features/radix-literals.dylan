define function radix-equal? () => (all-match :: <boolean>)
  let bin = #b101010;
  let oct = #o52;
  let hex = #x2A;
  bin = oct & oct = hex & bin = 42
end function;

radix-equal?(); // #t

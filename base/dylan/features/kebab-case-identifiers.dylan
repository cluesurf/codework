define function compute-net-total (gross-amount :: <integer>, discount-amount :: <integer>)
 => (net :: <integer>)
  gross-amount - discount-amount
end function;

compute-net-total(120, 25); // 95

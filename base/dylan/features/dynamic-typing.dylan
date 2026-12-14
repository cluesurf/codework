define function dynamic-rebind () => (sum :: <integer>, len :: <integer>)
  let slot = 10;
  let sum = slot + 5;
  slot := "ten";
  let len = slot.size;
  values(sum, len)
end function;

dynamic-rebind(); // 15, 3

comment Explicit mutable reference cell updated via cont updater;
function add_five cell;
  cont(cell) + 5 -> cont(cell)
end;

vars total;
consref(10) -> total;
add_five(total);
cont(total) =>

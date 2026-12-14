comment Parameters receive copies of values on the open stack;
function add_ten_locally amount;
  amount + 10 -> amount;
  amount
end;

vars price updated;
50 -> price;
add_ten_locally(price) -> updated;
updated =>
price =>

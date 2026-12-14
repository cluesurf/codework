// OpenSCAD passes arguments by value; local bindings cannot alter caller values
function add_ten_locally(amount) =
  let (updated = amount + 10)
  updated;

price = 50;
result = add_ten_locally(price);
echo(result, price); // ECHO: 60, 50

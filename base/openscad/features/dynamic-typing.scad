// OpenSCAD values carry runtime type tags inspected with is_num / is_string
function inspect(slot) =
  is_num(slot) ? slot + 5 : len(slot);

first = let (slot = 10) inspect(slot);
second = let (slot = "ten") inspect(slot);
echo(first, second); // ECHO: 15, 3

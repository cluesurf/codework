let printLabel = (item: {.. label: string}) => "Label is " ++ item#label;

class product = (productLabel: string, productPrice: int) => {
  as _;
  pub label: string = productLabel;
  pub price: int = productPrice;
};

let () = {
  let tea = new product("Tea", 5);
  assert(printLabel(tea) == "Label is Tea");
  print_endline(printLabel(tea));
};

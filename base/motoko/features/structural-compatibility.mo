type Product = {
  label : Text;
  price : Nat;
};

func printLabel(item : { label : Text }) : Text {
  "Label is " # item.label
};

let tea : Product = { label = "Tea"; price = 5 };
assert (printLabel(tea) == "Label is Tea");

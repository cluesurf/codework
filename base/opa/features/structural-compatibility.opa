type Product = { string label, int price }

// Opa checks record parameters structurally: any record with a string label field matches.
function string printLabel(item) {
  "Label is {item.label}"
}

Product tea = { label: "Tea", price: 5 };
println(printLabel(tea));

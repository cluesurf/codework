partial record Labeled
  String label;
end Labeled;

record Product
  String label;
  Real price;
end Product;

function printLabel
  input Labeled item;
  output String text;
algorithm
  text := item.label;
end printLabel;

model StructuralDemo
  Product tea = Product(label = "Tea", price = 5.0);
  String displayed = printLabel(tea);
end StructuralDemo;

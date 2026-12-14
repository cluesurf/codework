int LineTotal(int unitPrice, int quantity) {
   return unitPrice * quantity;
}

void OnStart() {
   int total = LineTotal(15, 3);
   Print(total);
}

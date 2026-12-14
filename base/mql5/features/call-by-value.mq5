int AddTenLocally(int amount) {
   amount = amount + 10;
   return amount;
}

void OnStart() {
   int price = 50;
   int updated = AddTenLocally(price);
   Print("returned=", updated, " callerPrice=", price);
}

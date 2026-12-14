int base = 10;

int AddBase(int x) {
   return x + base;
}

int Caller() {
   int base = 100;
   return AddBase(5);
}

void OnStart() {
   Print(Caller());
}

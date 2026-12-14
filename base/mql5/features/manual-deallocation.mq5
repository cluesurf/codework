class HeapFour {
public:
   int values[4];
   HeapFour() { values[0] = 5; values[1] = 10; values[2] = 15; values[3] = 20; }
};

int SumAndFree() {
   HeapFour *buffer = new HeapFour();
   int sum = 0;
   for (int i = 0; i < 4; i++) sum += buffer.values[i];
   delete buffer;
   buffer = NULL;
   return sum;
}

void OnStart() {
   Print(SumAndFree());
}

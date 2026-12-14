int callCounter = 0;

int GetIndex() {
   callCounter++;
   return 1;
}

typedef int (*IndexFn)();

void BumpSlot(int &counts[], IndexFn getIndex) {
   counts[getIndex()] += 5;
}

void OnStart() {
   int counts[] = {10, 20, 30};
   BumpSlot(counts, GetIndex);
   Print("slot=", counts[1], " calls=", callCounter);
}

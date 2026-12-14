void bumpSlot(List<int> counts, int Function() getIndex) {
  counts[getIndex()] += 5;
}

void main() {
  final counts = [10, 20];
  var callCounter = 0;
  int nextIndex() {
    callCounter++;
    return 1;
  }

  bumpSlot(counts, nextIndex);
  print('counts=$counts callCounter=$callCounter');
}

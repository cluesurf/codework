callCounter 0;

getIndex() {
  extrn callCounter;
  callCounter++;
  return(1);
}

bumpSlot(counts, indexFn) {
  /* Bell Labs B compound assignment =+ evaluates target once */
  counts[indexFn()] =+ 5;
}

main() {
  extrn callCounter, printf;
  auto counts 2;
  counts[0] = 10; counts[1] = 20; counts[2] = 30;
  bumpSlot(counts, getIndex);
  printf("%d %d*n", counts[1], callCounter);
}

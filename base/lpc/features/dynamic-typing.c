int *run_dynamic() {
  mixed slot = 10;
  int added = slot + 5;
  slot = "ten";
  int len = strlen(slot);
  return ({ added, len });
}

typedef Metrics {
  int count;
  int ratioMillis;
  bool active;
  byte labelLength;
};

init {
  Metrics m;
  assert(m.count == 0);
  assert(m.ratioMillis == 0);
  assert(m.active == false);
  assert(m.labelLength == 0);
}

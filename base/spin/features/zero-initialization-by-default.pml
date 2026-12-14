typedef Metrics {
  int count;
  int ratio;
  bool active;
  mtype label
}

init {
  Metrics m;
  assert(m.count == 0 && m.ratio == 0 && m.active == false && m.label == 0)
}

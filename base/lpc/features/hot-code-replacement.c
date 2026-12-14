// Live driver upgrade preserves count = 5 across /sys/worker v1 -> v2
private int count = 5;

int step() { return count += 10; } // v2 adds 10 instead of v1's +1

int hot_reload_and_step() {
  string saved = save_variable(count);
  destruct(find_object("/sys/worker"));
  object upgraded = load_object("/sys/worker");
  upgraded->restore_count(restore_variable(saved));
  return upgraded->step();
}

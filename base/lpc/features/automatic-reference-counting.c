// Reference-counted object lifecycle in LPC
private string label;
private string *log;

void create(string name, string *shared_log) {
  label = name;
  log = shared_log;
}

void remove() {
  log += ({ label });
  destruct(this_object());
}

void release_when_unreferenced(object first, object second) {
  first = 0;
  if (second) { second->remove(); second = 0; }
}

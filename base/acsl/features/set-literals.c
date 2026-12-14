#include <string.h>
/*@ logic set<char*> tags = { "red", "blue", "red", "green" };
  @ lemma has_primary:
  @   ("red" \in tags) && ("blue" \in tags) && ("green" \in tags);
  @*/
/*@ assigns \nothing;
  @ ensures \result == 3;
  @*/
int unique_tag_count(void) {
  const char *items[4] = { "red", "blue", "red", "green" };
  int count = 0;
  for (int i = 0; i < 4; i++) {
    int dup = 0;
    for (int j = 0; j < i; j++) {
      if (strcmp(items[j], items[i]) == 0) dup = 1;
    }
    if (!dup) count++;
  }
  return count;
}

#include <stddef.h>
/*@ requires \valid_read(code + (0 .. 2));
  @ assigns \nothing;
  @ ensures \result == \null || \valid_read(\result);
  @*/
const char *find_city(const char *code) {
  if (code[0] == 'B' && code[1] == 'K' && code[2] == 'Y') {
    return "Berkeley";
  }
  return NULL;
}
/*@ requires \valid_read(code + (0 .. 2));
  @ assigns \nothing;
  @ ensures \valid_read(\result);
  @*/
const char *resolve_city(const char *code) {
  const char *city = find_city(code);
  return city != NULL ? city : "unknown";
}

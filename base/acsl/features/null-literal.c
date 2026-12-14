#include <stddef.h>
/*@ behavior absent:
  @   assumes nickname == \null;
  @   ensures \valid_read(\result);
  @ behavior present:
  @   assumes \valid_read(nickname);
  @   ensures \result == nickname;
  @ assigns \nothing;
  @*/
const char *display_name(const char *nickname) {
  return nickname == NULL ? "guest" : nickname;
}

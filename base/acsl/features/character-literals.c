#include <wchar.h>
/*@ assigns \nothing;
  @ ensures \result == 65;
  @*/
int char_codes(void) {
  char letter = 'A';
  wchar_t omega = L'\u03A9';
  //@ assert (integer)letter == 65 && (integer)omega == 0x03A9;
  return (int)letter;
}

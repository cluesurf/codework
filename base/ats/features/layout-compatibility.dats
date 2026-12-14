#include "share/atspre_staload.hats"

%{^
#include <stddef.h>
#include <stdint.h>
typedef struct {
  uint8_t tag;
  uint8_t flags;
  uint16_t length;
} packet_header_t;
#define offset_tag() offsetof(packet_header_t, tag)
#define offset_flags() offsetof(packet_header_t, flags)
#define offset_length() offsetof(packet_header_t, length)
%}

typedef packet_header =
  $extype_struct "packet_header_t" of {
    tag= uint8, flags= uint8, length= uint16
  }

extern fun offset_tag (): size_t = "mac#offset_tag"
extern fun offset_flags (): size_t = "mac#offset_flags"
extern fun offset_length (): size_t = "mac#offset_length"

implement main0 () = let
  val () = assertloc (sizeof<packet_header> = i2sz 4)
  val () = assertloc (offset_tag () = i2sz 0)
  val () = assertloc (offset_flags () = i2sz 1)
  val () = assertloc (offset_length () = i2sz 2)
in
  println! ("size=", sizeof<packet_header>, " offsets=0,1,2")
end

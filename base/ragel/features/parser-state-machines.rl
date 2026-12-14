#include <stdint.h>

%%{
  machine packet_parser;
  alphtype unsigned short;
  start: (
    0x0800 -> parse_ipv4 |
    (any - 0x0800) -> accept
  ),
  parse_ipv4: (
    any @{ ipv4_parsed = 1; } -> accept
  ),
  accept: (
    '' @{ accepted = 1; } -> final
  );
  write data;
}%%

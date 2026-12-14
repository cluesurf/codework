\ Forth-2012 s\" interprets standard escape sequences inside quoted text
: greeting ( -- c-addr u )
  s\" Hello, \"world\"\n" ;

greeting type     \ Hello, "world" followed by newline
greeting nip . cr \ 15

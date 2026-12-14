#!/usr/bin/env gforth
\ Gforth ignores a leading #! shebang line when executing a script file

: main ( -- )
  ." ok" cr ;

main
bye

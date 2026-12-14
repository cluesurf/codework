: load-code ( -- )
  sourcefilename { addr len }
  begin len 0> if addr len + 1- c@ [char] / <> else false then while
    len 1- to len
  repeat
  len 7 + allocate throw { buf }
  addr buf len cmove
  s" code.fs" buf len + swap cmove
  buf len 7 + included
  buf free throw ;
load-code

hello-message type cr
bye

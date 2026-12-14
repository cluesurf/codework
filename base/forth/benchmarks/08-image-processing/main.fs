decimal

16 cells allocate throw value user-arg-addrs
16 cells allocate throw value user-arg-lens
0 value user-arg-count

0 value raw-buf
0 value raw-len
0 value in-w
0 value in-h
0 value data-offset

0 value out-w
0 value out-h
0 value gray-arr
0 value resized-arr
0 value horiz-arr
0 value blurred-arr
0 value edges-arr
0 value out-bytes

fvariable min-v
fvariable max-v
fvariable fscale
fvariable cur-fy
fvariable cur-omfy

: .int ( n -- )
  s>d dup >r dabs <# #s r> sign #> type ;

: .f4 ( F: r -- )
  0 { scaled }
  10000e f* 0.5e f+ f>d drop to scaled
  scaled 10000 /mod
  .int [char] . emit
  s>d <# # # # # #> type ;

: ends-with-fs? ( c-addr u -- flag )
  dup 3 >= if
    + 3 - 3 s" .fs" compare 0=
  else
    2drop false
  then ;

: collect-user-args ( -- )
  0 { skipped-script }
  1 begin dup argc @ < while
    dup arg 2dup s" -e" compare 0= if
      2drop 2 +
    else
      skipped-script 0= if
        2dup ends-with-fs? if
          2drop 1 to skipped-script 1 +
        else
          user-arg-count 16 < if
            user-arg-count cells user-arg-lens + !
            user-arg-count cells user-arg-addrs + !
            user-arg-count 1+ to user-arg-count
          else
            2drop
          then
          1+
        then
      else
        user-arg-count 16 < if
          user-arg-count cells user-arg-lens + !
          user-arg-count cells user-arg-addrs + !
          user-arg-count 1+ to user-arg-count
        else
          2drop
        then
        1+
      then
    then
  repeat
  drop ;

: get-user-arg ( idx -- c-addr u )
  dup user-arg-count < if
    dup cells user-arg-addrs + @ swap cells user-arg-lens + @
  else
    drop 0 0
  then ;

: parse-uint ( c-addr u -- n )
  0 0 2swap >number 2drop drop ;

: ws-char? ( ch -- flag )
  dup 32 = over 9 = or over 10 = or swap 13 = or ;

: parse-p6-header ( -- )
  0 0 0 0 0 { i tok-count start b maxv }
  4 cells allocate throw { tok-addrs }
  4 cells allocate throw { tok-lens }
  0 to i
  0 to tok-count
  begin tok-count 4 < i raw-len < and while
    begin i raw-len < if raw-buf i + c@ ws-char? else false then while
      i 1+ to i
    repeat
    i raw-len < if
      raw-buf i + c@ [char] # = if
        begin i raw-len < if raw-buf i + c@ 10 <> else false then while
          i 1+ to i
        repeat
      else
        i to start
        begin i raw-len < if
          raw-buf i + c@ dup ws-char? 0= swap [char] # <> and
        else false then while
          i 1+ to i
        repeat
        i start > if
          raw-buf start + tok-count cells tok-addrs + !
          i start - tok-count cells tok-lens + !
          tok-count 1+ to tok-count
        then
      then
    then
  repeat

  tok-count 4 < if ." Invalid P6 header" cr 1 (bye) then
  tok-addrs @ tok-lens @ s" P6" compare 0<> if ." Expected P6" cr 1 (bye) then
  tok-addrs cell+ @ tok-lens cell+ @ parse-uint to in-w
  tok-addrs 2 cells + @ tok-lens 2 cells + @ parse-uint to in-h
  tok-addrs 3 cells + @ tok-lens 3 cells + @ parse-uint to maxv
  maxv 255 <> if ." Unsupported maxval" cr 1 (bye) then
  i 1+ to data-offset
  tok-addrs free throw
  tok-lens free throw ;

: clamp-coord ( v hi -- v' )
  min 0 max ;

: format-p5-header ( c-addr -- u )
  0 0 0 { buf pos len }
  to buf
  0 to pos
  s" P5" buf pos + swap cmove 2 to pos
  10 buf pos + c! pos 1+ to pos
  out-w s>d <# #s #> to len buf pos + swap cmove pos len + to pos
  32 buf pos + c! pos 1+ to pos
  out-h s>d <# #s #> to len buf pos + swap cmove pos len + to pos
  10 buf pos + c! pos 1+ to pos
  s" 255" buf pos + swap cmove pos 3 + to pos
  10 buf pos + c! pos 1+ to pos
  pos ;

: run-image ( -- )
  0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 { in-pixels out-pixels p dx dy x y x0 x1 y0 y1 xm2 xm1 xp1 xp2 ym2 ym1 yp1 yp2 val min-u8 max-u8 pix-sum fid sx-x0 sx-x1 sx-fx sx-omfx hdr-buf hdr-len }
  collect-user-args
  user-arg-count 4 < if
    ." Usage: main.fs <input_ppm> <output_pgm> <out_width> <out_height> [workers]" cr
    1 (bye)
  then

  0 get-user-arg slurp-file to raw-len to raw-buf
  2 get-user-arg parse-uint to out-w
  3 get-user-arg parse-uint to out-h

  parse-p6-header
  in-w in-h * to in-pixels
  out-w out-h * to out-pixels

  in-pixels floats allocate throw to gray-arr
  out-pixels floats allocate throw to resized-arr
  out-pixels floats allocate throw to horiz-arr
  out-pixels floats allocate throw to blurred-arr
  out-pixels floats allocate throw to edges-arr
  out-pixels allocate throw to out-bytes

  data-offset to p
  in-pixels 0 ?do
    raw-buf p + c@ s>f 0.299e f*
    raw-buf p 1+ + c@ s>f 0.587e f* f+
    raw-buf p 2 + + c@ s>f 0.114e f* f+
    gray-arr i floats + f!
    p 3 + to p
  loop
  raw-buf free throw

  out-w cells allocate throw to sx-x0
  out-w cells allocate throw to sx-x1
  out-w floats allocate throw to sx-fx
  out-w floats allocate throw to sx-omfx

  out-w 0 ?do
    out-w 1 > if
      i in-w 1- * s>f out-w 1- s>f f/
    else
      0e
    then
    fdup f>d drop dup to x0
    1+ in-w 1- min to x1
    x0 s>f f-
    x0 i cells sx-x0 + !
    x1 i cells sx-x1 + !
    fdup sx-fx i floats + f!
    1e fswap f- sx-omfx i floats + f!
  loop

  out-h 0 ?do
    i to dy
    out-h 1 > if
      dy in-h 1- * s>f out-h 1- s>f f/
    else
      0e
    then
    fdup f>d drop dup to y0
    1+ in-h 1- min to y1
    y0 s>f f- fdup cur-fy f!
    1e fswap f- cur-omfy f!
    out-w 0 ?do
      i to dx
      dx cells sx-x0 + @ to x0
      dx cells sx-x1 + @ to x1
      gray-arr y0 in-w * x0 + floats + f@
      sx-omfx dx floats + f@ f* cur-omfy f@ f*
      gray-arr y0 in-w * x1 + floats + f@
      sx-fx dx floats + f@ f* cur-omfy f@ f* f+
      gray-arr y1 in-w * x0 + floats + f@
      sx-omfx dx floats + f@ f* cur-fy f@ f* f+
      gray-arr y1 in-w * x1 + floats + f@
      sx-fx dx floats + f@ f* cur-fy f@ f* f+
      resized-arr dy out-w * dx + floats + f!
    loop
  loop

  sx-x0 free throw
  sx-x1 free throw
  sx-fx free throw
  sx-omfx free throw

  \ Separable 5x5 Gaussian horizontal pass
  out-h 0 ?do
    i out-w * to y
    out-w 0 ?do
      i to x
      x 2 - out-w 1- clamp-coord to xm2
      x 1 - out-w 1- clamp-coord to xm1
      x 1 + out-w 1- clamp-coord to xp1
      x 2 + out-w 1- clamp-coord to xp2
      resized-arr y xm2 + floats + f@
      resized-arr y xm1 + floats + f@ 4e f* f+
      resized-arr y x + floats + f@ 6e f* f+
      resized-arr y xp1 + floats + f@ 4e f* f+
      resized-arr y xp2 + floats + f@ f+
      horiz-arr y x + floats + f!
    loop
  loop

  \ Separable 5x5 Gaussian vertical pass (/ 256)
  out-h 0 ?do
    i to y
    y 2 - out-h 1- clamp-coord out-w * to ym2
    y 1 - out-h 1- clamp-coord out-w * to ym1
    y 1 + out-h 1- clamp-coord out-w * to yp1
    y 2 + out-h 1- clamp-coord out-w * to yp2
    y out-w * to y0
    out-w 0 ?do
      i to x
      horiz-arr ym2 x + floats + f@
      horiz-arr ym1 x + floats + f@ 4e f* f+
      horiz-arr y0 x + floats + f@ 6e f* f+
      horiz-arr yp1 x + floats + f@ 4e f* f+
      horiz-arr yp2 x + floats + f@ f+
      256e f/
      blurred-arr y0 x + floats + f!
    loop
  loop

  \ 3x3 Sobel magnitude
  1e300 min-v f!
  -1e300 max-v f!
  out-h 0 ?do
    i to y
    y 1 - out-h 1- clamp-coord out-w * to ym1
    y out-w * to y0
    y 1 + out-h 1- clamp-coord out-w * to yp1
    out-w 0 ?do
      i to x
      x 1 - out-w 1- clamp-coord to xm1
      x 1 + out-w 1- clamp-coord to xp1
      blurred-arr ym1 xm1 + floats + f@ fnegate
      blurred-arr ym1 xp1 + floats + f@ f+
      blurred-arr y0 xm1 + floats + f@ -2e f* f+
      blurred-arr y0 xp1 + floats + f@ 2e f* f+
      blurred-arr yp1 xm1 + floats + f@ f-
      blurred-arr yp1 xp1 + floats + f@ f+
      blurred-arr ym1 xm1 + floats + f@ fnegate
      blurred-arr ym1 x + floats + f@ -2e f* f+
      blurred-arr ym1 xp1 + floats + f@ f-
      blurred-arr yp1 xm1 + floats + f@ f+
      blurred-arr yp1 x + floats + f@ 2e f* f+
      blurred-arr yp1 xp1 + floats + f@ f+
      fdup f* fswap fdup f* f+ fsqrt
      fdup edges-arr y0 x + floats + f!
      fdup min-v f@ f< if fdup min-v f! then
      fdup max-v f@ f> if max-v f! else fdrop then
    loop
  loop

  max-v f@ min-v f@ f-
  255 to min-u8
  0 to max-u8
  0 to pix-sum
  fdup 1e-12 f< if
    fdrop
    out-bytes out-pixels erase
    0 to min-u8
    0 to max-u8
  else
    255e fswap f/ fscale f!
    out-pixels 0 ?do
      edges-arr i floats + f@ min-v f@ f- fscale f@ f* 0.5e f+
      fdup 0e f< if fdrop 0 else
        fdup 255e f> if fdrop 255 else f>d drop 0 max 255 min then
      then
      to val
      val out-bytes i + c!
      val min-u8 min to min-u8
      val max-u8 max to max-u8
      pix-sum val + to pix-sum
    loop
  then

  128 allocate throw to hdr-buf
  hdr-buf format-p5-header to hdr-len
  1 get-user-arg w/o bin create-file throw to fid
  hdr-buf hdr-len fid write-file throw
  out-bytes out-pixels fid write-file throw
  fid close-file throw
  hdr-buf free throw

  ." dimensions " out-w .int ." x" out-h .int
  ."  min " min-u8 .int
  ."  max " max-u8 .int
  ."  mean " pix-sum s>f out-pixels s>f f/ .f4
  ."  sum " pix-sum .int cr

  gray-arr free throw
  resized-arr free throw
  horiz-arr free throw
  blurred-arr free throw
  edges-arr free throw
  out-bytes free throw ;

run-image
bye

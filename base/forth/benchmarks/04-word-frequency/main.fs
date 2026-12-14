decimal

10 value top-n
0 value input-buf
0 value input-len

4096 value table-cap
0 value slots-ptr
2048 value entries-cap
0 value entries-ptr
0 value unique-count
0 value total-words
0 value order-ptr

4096 value word-cap
0 value word-buf
0 value word-len

: .int ( n -- )
  s>d dup >r dabs <# #s r> sign #> type ;

: ends-with-fs? ( c-addr u -- flag )
  dup 3 >= if
    + 3 - 3 s" .fs" compare 0=
  else
    2drop false
  then ;

: parse-uint ( c-addr u -- n )
  0 0 2swap >number 2drop drop ;

16 cells allocate throw value user-arg-addrs
16 cells allocate throw value user-arg-lens
0 value user-arg-count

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

: entry-addr ( idx -- addr )
  3 * cells entries-ptr + ;

: hash-word ( c-addr u -- h )
  5381 -rot
  0 ?do
    dup i + c@
    rot dup 5 lshift + + swap
  loop
  drop ;

: grow-entries ( -- )
  entries-cap 2 * to entries-cap
  entries-ptr entries-cap 3 * cells resize throw to entries-ptr ;

: rehash-table ( -- )
  0 0 0 0 { new-cap new-slots idx mask }
  table-cap 2 * to new-cap
  new-cap cells allocate throw to new-slots
  new-slots new-cap cells erase
  new-cap 1- to mask

  unique-count 0 ?do
    i entry-addr dup @ swap cell+ @ hash-word mask and to idx
    begin idx cells new-slots + @ 0<> while
      idx 1+ mask and to idx
    repeat
    i 1+ idx cells new-slots + !
  loop

  slots-ptr free throw
  new-slots to slots-ptr
  new-cap to table-cap ;

: record-word ( c-addr u -- )
  0 0 0 0 0 { addr len mask idx slot }
  to len to addr
  total-words 1+ to total-words

  unique-count 2 * table-cap >= if
    rehash-table
  then

  table-cap 1- to mask
  addr len hash-word mask and to idx

  begin
    idx cells slots-ptr + @ to slot
    slot 0= if
      unique-count entries-cap >= if
        grow-entries
      then
      len allocate throw { copy-ptr }
      addr copy-ptr len cmove
      unique-count entry-addr { ent }
      copy-ptr ent !
      len ent cell+ !
      1 ent 2 cells + !
      unique-count 1+ dup idx cells slots-ptr + ! to unique-count
      exit
    then
    slot 1- entry-addr { ent }
    ent @ ent cell+ @ addr len compare 0= if
      ent 2 cells + @ 1+ ent 2 cells + !
      exit
    then
    idx 1+ mask and to idx
  again ;

: append-word-char ( ch -- )
  word-len word-cap >= if
    word-cap 2 * to word-cap
    word-buf word-cap resize throw to word-buf
  then
  word-buf word-len + c!
  word-len 1+ to word-len ;

: flush-word ( -- )
  word-len 0> if
    word-buf word-len record-word
    0 to word-len
  then ;

: entry-before? ( idx1 idx2 -- flag )
  0 0 0 0 { e1 e2 c1 c2 }
  entry-addr to e2
  entry-addr to e1
  e1 2 cells + @ to c1
  e2 2 cells + @ to c2
  c1 c2 > if true exit then
  c1 c2 < if false exit then
  e1 @ e1 cell+ @ e2 @ e2 cell+ @ compare 0< ;

: qsort-range ( lo hi -- )
  0 0 0 { lo hi pivot i j }
  begin lo hi < while
    lo hi + 2/ cells order-ptr + @ to pivot
    lo to i
    hi to j
    begin
      begin i cells order-ptr + @ pivot entry-before? while i 1+ to i repeat
      begin pivot j cells order-ptr + @ entry-before? while j 1- to j repeat
      i j <= if
        i cells order-ptr + @
        j cells order-ptr + @
        i cells order-ptr + !
        j cells order-ptr + !
        i 1+ to i
        j 1- to j
      then
      i j >
    until
    j lo - hi i - < if
      lo j < if lo j recurse then
      i to lo
    else
      i hi < if i hi recurse then
      j to hi
    then
  repeat ;

: run-word-freq ( -- )
  0 0 0 { ch limit ent }
  collect-user-args
  user-arg-count 1 < if
    ." Usage: main.fs <input_file> [top_n]" cr
    1 (bye)
  then

  0 get-user-arg slurp-file to input-len to input-buf
  1 get-user-arg dup 0> if
    parse-uint to top-n
  else
    2drop
  then

  table-cap cells allocate throw to slots-ptr
  slots-ptr table-cap cells erase
  entries-cap 3 * cells allocate throw to entries-ptr
  word-cap allocate throw to word-buf

  input-len 0 ?do
    input-buf i + c@ to ch
    ch [char] A >= ch [char] Z <= and if
      ch 32 + append-word-char
    else
      ch [char] a >= ch [char] z <= and if
        ch append-word-char
      else
        flush-word
      then
    then
  loop
  flush-word

  input-buf 0<> if input-buf free throw then
  word-buf free throw
  slots-ptr free throw

  unique-count 0> if
    unique-count cells allocate throw to order-ptr
    unique-count 0 ?do
      i i cells order-ptr + !
    loop
    0 unique-count 1- qsort-range
    top-n unique-count min to limit
    limit 0 ?do
      i cells order-ptr + @ entry-addr to ent
      ent @ ent cell+ @ type space ent 2 cells + @ .int cr
    loop
    order-ptr free throw
  then

  ." total " total-words .int ."  unique " unique-count .int cr

  unique-count 0 ?do
    i entry-addr @ free throw
  loop
  entries-ptr free throw ;

run-word-freq
bye

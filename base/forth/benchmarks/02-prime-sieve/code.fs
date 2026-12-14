decimal

0 value sieve-limit
0 value flags-ptr
0 value prime-count
0 value last-prime
0 value prime-sum

: sieve-primes ( limit -- count last-prime sum )
  to sieve-limit
  sieve-limit 2 < if
    0 0 0 exit
  then

  sieve-limit 1+ allocate throw to flags-ptr
  flags-ptr sieve-limit 1+ 1 fill
  0 flags-ptr c!
  0 flags-ptr 1+ c!

  2 begin dup dup * sieve-limit <= while
    dup flags-ptr + c@ 0<> if
      dup dup * begin dup sieve-limit <= while
        0 over flags-ptr + c!
        over +
      repeat
      drop
    then
    1+
  repeat
  drop

  0 to prime-count
  0 to last-prime
  0 to prime-sum

  sieve-limit 1+ 2 ?do
    i flags-ptr + c@ 0<> if
      prime-count 1+ to prime-count
      i to last-prime
      prime-sum i + to prime-sum
    then
  loop

  flags-ptr free throw
  prime-count last-prime prime-sum ;

\ Forth binds dictionary words early and keeps locals private to each word
\ (named base-val to avoid shadowing Forth's built-in BASE radix variable)
10 constant base-val

: add-base ( x -- sum )
  base-val + ;

: caller ( -- result )
  100 {: base-val :}
  5 add-base ;

caller . cr \ 15

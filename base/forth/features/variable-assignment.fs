\ VARIABLE allocates a mutable cell updated with ! and read with @
variable score

: update-score ( -- final )
  10 score !
  score @ 15 + score !
  40 score !
  score @ ;

update-score . cr \ 40

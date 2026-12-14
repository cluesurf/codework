$[ code.mm $]

le-1-3 $p |- le S 0 S S S 0 $=
  n0
  n0 ns ns
  n0 ns ns le-zero
  le-succ $.

le-2-4 $p |- le S S 0 S S S S 0 $=
  n0 ns
  n0 ns ns ns
  le-1-3
  le-succ $.

le-3-5 $p |- le S S S 0 S S S S S 0 $=
  n0 ns ns
  n0 ns ns ns ns
  le-2-4
  le-succ $.

verify-insert-sorted-tail $p |- sorted ( insert S S S 0 ( cons S S S S S 0 nil ) ) $=
  n0 ns ns ns
  n0 ns ns ns ns ns
  le-3-5
  sorted-insert-single-le $.

verify-insert-sorted-sample $p |- sorted ( insert S S S 0 ( cons S 0 ( cons S S S S S 0 nil ) ) ) $=
  n0 ns ns ns
  n0 ns
  n0 ns ns ns ns ns lnil lcons
  le-1-3
  verify-insert-sorted-tail
  ins-sorted-gt $.

verify-insert-member-new $p |- member S S S 0 ( insert S S S 0 ( cons S 0 ( cons S S S S S 0 nil ) ) ) $=
  n0 ns ns ns
  n0 ns n0 ns ns ns ns ns lnil lcons lcons
  ins-mem-self $.

verify-insert-member-old $p |- member S S S S S 0 ( insert S S S 0 ( cons S 0 ( cons S S S S S 0 nil ) ) ) $=
  n0 ns ns ns
  n0 ns ns ns ns ns
  n0 ns n0 ns ns ns ns ns lnil lcons lcons
  n0 ns ns ns ns ns
  n0 ns
  n0 ns ns ns ns ns lnil lcons
  n0 ns ns ns ns ns lnil mem-here
  mem-there
  ins-mem-old $.

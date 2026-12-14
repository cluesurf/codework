$( Ordered list insertion preserving sortedness and membership in Metamath $)

$c nat list |- 0 S nil cons le sorted insert member ( ) $.
$v x y z xs ys $.

nx $f nat x $.
ny $f nat y $.
nz $f nat z $.
lxs $f list xs $.
lys $f list ys $.

n0 $a nat 0 $.
ns $a nat S x $.
lnil $a list nil $.
lcons $a list ( cons x xs ) $.
linsert $a list ( insert x xs ) $.

le-zero $a |- le 0 x $.

${
  le-succ.1 $e |- le x y $.
  le-succ $a |- le S x S y $.
$}

sorted-nil $a |- sorted nil $.
sorted-single $a |- sorted ( cons x nil ) $.

${
  sc.1 $e |- le x y $.
  sc.2 $e |- sorted ( cons y xs ) $.
  sorted-cons $a |- sorted ( cons x ( cons y xs ) ) $.
$}

mem-here $a |- member x ( cons x xs ) $.

${
  mt.1 $e |- member x xs $.
  mem-there $a |- member x ( cons y xs ) $.
$}

ins-sorted-nil $a |- sorted ( insert x nil ) $.

${
  is-le.1 $e |- le x y $.
  is-le.2 $e |- sorted ( cons y xs ) $.
  ins-sorted-le $a |- sorted ( insert x ( cons y xs ) ) $.
$}

${
  is-gt.1 $e |- le y x $.
  is-gt.2 $e |- sorted ( insert x xs ) $.
  ins-sorted-gt $a |- sorted ( insert x ( cons y xs ) ) $.
$}

ins-mem-self $a |- member x ( insert x xs ) $.

${
  imo.1 $e |- member y xs $.
  ins-mem-old $a |- member y ( insert x xs ) $.
$}

${
  is-single.1 $e |- le x y $.
  sorted-insert-single-le $p |- sorted ( insert x ( cons y nil ) ) $=
    nx ny lnil is-single.1 ny sorted-single ins-sorted-le $.
$}

${
  is-single-gt.1 $e |- le y x $.
  sorted-insert-single-gt $p |- sorted ( insert x ( cons y nil ) ) $=
    nx ny lnil is-single-gt.1 nx ins-sorted-nil ins-sorted-gt $.
$}

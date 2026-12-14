datatype slist (lo: int, n: int) =
  | {lo:int} slist_nil (lo, 0) of ()
  | {lo:int; x:int | lo <= x} {n:nat}
    slist_cons (lo, n + 1) of (int x, slist (x, n))

fun insert_sorted {lo:int; x:int | lo <= x} {n:nat} .<n>.
  (x: int x, xs: slist (lo, n)) : slist (lo, n + 1) =
  case+ xs of
  | slist_nil () => slist_cons (x, slist_nil ())
  | slist_cons (head, tail) =>
      if x <= head then
        slist_cons (x, slist_cons (head, tail))
      else
        slist_cons (head, insert_sorted (x, tail))

fun member_slist {lo:int} {n:nat} .<n>.
  (target: int, xs: slist (lo, n)) : bool =
  case+ xs of
  | slist_nil () => false
  | slist_cons (head, tail) =>
      if target = head then true else member_slist (target, tail)

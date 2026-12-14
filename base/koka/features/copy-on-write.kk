// Perceus shares immutable structure on assignment and copies lazily when refcount > 1.
pub fip fun replace-head(xs : list<int>, replacement : int) : list<int>
  match xs
    Cons(_, tail) -> Cons(replacement, tail)
    Nil -> Nil

pub fun main()
  val original = [10, 20, 30]
  val shared = original
  // Because `original` is still live, `replace-head` copies the head cell lazily.
  val updated = replace-head(shared, 99)
  println("original=" ++ original.map(fn(x) x.show).join(", "))
  println("updated=" ++ updated.map(fn(x) x.show).join(", "))

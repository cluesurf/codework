/*@ logic A first_or_default<A>(list<A> items, A fallback) =
  @   items == \Nil ? fallback : \nth(items, 0);
  @ lemma int_first:
  @   first_or_default<integer>(\Cons(10, \Cons(20, \Nil)), 0) == 10;
  @ lemma str_fallback:
  @   first_or_default<char*>(\Nil, "none") == "none";
  @*/

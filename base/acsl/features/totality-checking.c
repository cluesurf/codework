/*@ axiomatic TotalListLen {
  @   logic integer list_len(list<integer> xs);
  @   axiom len_nil: list_len(\Nil) == 0;
  @   axiom len_cons:
  @     \forall integer x, list<integer> tl;
  @       list_len(\Cons(x, tl)) == 1 + list_len(tl);
  @ }
  @ lemma three_elems:
  @   list_len(\Cons(1, \Cons(2, \Cons(3, \Nil)))) == 3;
  @*/

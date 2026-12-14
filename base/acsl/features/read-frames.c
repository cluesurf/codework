typedef struct { int val; } Box;
/*@ requires \valid_read(a) && \valid_read(b);
  @ assigns \result \from a->val, b->val;
  @ ensures \result == a->val + b->val;
  @*/
int box_sum(const Box *a, const Box *b) {
  return a->val + b->val;
}
/*@ requires \valid_read(a) && \valid_read(b) && \valid(c);
  @ requires \separated(c, a) && \separated(c, b);
  @ assigns c->val;
  @ ensures box_sum_unchanged: a->val + b->val == \old(a->val + b->val);
  @*/
int mutate_unrelated(const Box *a, const Box *b, Box *c) {
  int before = box_sum(a, b);
  c->val = 99;
  return before;
}

typedef struct { int x; } Point;
/*@ requires \valid(p);
  @ assigns p->x;
  @ ensures p->x == v;
  @*/
void set_x(Point *p, int v) {
  p->x = v;
}
/*@ requires \valid(p) && \valid(q) && \separated(p, q);
  @ assigns p->x;
  @ ensures q->x == \old(q->x);
  @*/
void update_disjoint(Point *p, Point *q) {
  set_x(p, 9);
}

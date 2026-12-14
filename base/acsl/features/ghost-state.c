typedef struct {
  int data[16];
  int top;
  /*@ ghost int history[16]; */
} Stack;
/*@ requires \valid(s) && 0 <= s->top < 16;
  @ assigns s->data[s->top], s->top, s->history[s->top];
  @ ensures s->top == \old(s->top) + 1;
  @ ensures s->history[\old(s->top)] == x;
  @*/
void push(Stack *s, int x) {
  s->data[s->top] = x;
  /*@ ghost s->history[s->top] = x; */
  s->top += 1;
}

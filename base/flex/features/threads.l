%option reentrant noyywrap
%{
#include <pthread.h>
#include <stdio.h>
struct Slice { int vals[3]; int sum; };
void *worker(void *arg) {
  struct Slice *s = (struct Slice *)arg;
  s->sum = s->vals[0] + s->vals[1] + s->vals[2];
  return NULL;
}
%}
%%
"sum" {
  struct Slice a = {{1, 2, 3}, 0}, b = {{4, 5, 6}, 0};
  pthread_t t1, t2;
  pthread_create(&t1, NULL, worker, &a); pthread_create(&t2, NULL, worker, &b);
  pthread_join(t1, NULL); pthread_join(t2, NULL);
  printf("%d\n", a.sum + b.sum);
}
.|\n  ;
%%

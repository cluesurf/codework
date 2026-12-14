#ifndef ACSL_STATE_MACHINE_INVARIANT_CODE_H
#define ACSL_STATE_MACHINE_INVARIANT_CODE_H

enum Location {
  LOC_IDLE = 0,
  LOC_WAIT = 1,
  LOC_CS = 2
};

struct MutexState {
  int flag1;
  int flag2;
  int turn;
  int loc1;
  int loc2;
};

/*@ predicate MutexSafe(struct MutexState *s) =
  @   \valid(s) &&
  @   (s->flag1 == 0 || s->flag1 == 1) &&
  @   (s->flag2 == 0 || s->flag2 == 1) &&
  @   (s->turn == 1 || s->turn == 2) &&
  @   (s->loc1 == LOC_IDLE || s->loc1 == LOC_WAIT || s->loc1 == LOC_CS) &&
  @   (s->loc2 == LOC_IDLE || s->loc2 == LOC_WAIT || s->loc2 == LOC_CS) &&
  @   (s->loc1 != LOC_IDLE ==> s->flag1 == 1) &&
  @   (s->loc2 != LOC_IDLE ==> s->flag2 == 1) &&
  @   !(s->loc1 == LOC_CS && s->loc2 == LOC_CS);
  @*/

/*@ requires \valid(s);
  @ assigns *s;
  @ ensures MutexSafe(s);
  @ ensures s->loc1 == LOC_IDLE && s->loc2 == LOC_IDLE;
  @*/
static inline void mutex_init(struct MutexState *s) {
  s->flag1 = 0;
  s->flag2 = 0;
  s->turn = 1;
  s->loc1 = LOC_IDLE;
  s->loc2 = LOC_IDLE;
}

/*@ requires MutexSafe(s);
  @ requires s->loc1 == LOC_IDLE;
  @ assigns s->flag1, s->turn, s->loc1;
  @ ensures MutexSafe(s);
  @ ensures s->loc1 == LOC_WAIT && s->turn == 2;
  @*/
static inline void mutex_request1(struct MutexState *s) {
  s->flag1 = 1;
  s->turn = 2;
  s->loc1 = LOC_WAIT;
}

/*@ requires MutexSafe(s);
  @ requires s->loc1 == LOC_WAIT && (s->flag2 == 0 || s->turn == 1);
  @ assigns s->loc1;
  @ ensures MutexSafe(s);
  @ ensures s->loc1 == LOC_CS;
  @*/
static inline void mutex_enter1(struct MutexState *s) {
  s->loc1 = LOC_CS;
}

/*@ requires MutexSafe(s);
  @ requires s->loc1 == LOC_CS;
  @ assigns s->flag1, s->loc1;
  @ ensures MutexSafe(s);
  @ ensures s->loc1 == LOC_IDLE && s->flag1 == 0;
  @*/
static inline void mutex_exit1(struct MutexState *s) {
  s->flag1 = 0;
  s->loc1 = LOC_IDLE;
}

/*@ requires MutexSafe(s);
  @ requires s->loc2 == LOC_IDLE;
  @ assigns s->flag2, s->turn, s->loc2;
  @ ensures MutexSafe(s);
  @ ensures s->loc2 == LOC_WAIT && s->turn == 1;
  @*/
static inline void mutex_request2(struct MutexState *s) {
  s->flag2 = 1;
  s->turn = 1;
  s->loc2 = LOC_WAIT;
}

/*@ requires MutexSafe(s);
  @ requires s->loc2 == LOC_WAIT && (s->flag1 == 0 || s->turn == 2);
  @ assigns s->loc2;
  @ ensures MutexSafe(s);
  @ ensures s->loc2 == LOC_CS;
  @*/
static inline void mutex_enter2(struct MutexState *s) {
  s->loc2 = LOC_CS;
}

/*@ requires MutexSafe(s);
  @ requires s->loc2 == LOC_CS;
  @ assigns s->flag2, s->loc2;
  @ ensures MutexSafe(s);
  @ ensures s->loc2 == LOC_IDLE && s->flag2 == 0;
  @*/
static inline void mutex_exit2(struct MutexState *s) {
  s->flag2 = 0;
  s->loc2 = LOC_IDLE;
}

#endif

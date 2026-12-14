class Code {
  static final int IDLE = 0;
  static final int WAIT = 1;
  static final int CS = 2;

  /*@ spec_public @*/ boolean flag1 = false;
  /*@ spec_public @*/ boolean flag2 = false;
  /*@ spec_public @*/ int turn = 1;
  /*@ spec_public @*/ int loc1 = IDLE;
  /*@ spec_public @*/ int loc2 = IDLE;

  //@ public invariant turn == 1 || turn == 2;
  //@ public invariant loc1 == IDLE || loc1 == WAIT || loc1 == CS;
  //@ public invariant loc2 == IDLE || loc2 == WAIT || loc2 == CS;
  //@ public invariant (loc1 != IDLE) ==> flag1;
  //@ public invariant (loc2 != IDLE) ==> flag2;
  //@ public invariant !(loc1 == CS && loc2 == CS);

  /*@ public normal_behavior
    @   requires loc1 == IDLE;
    @   assignable flag1, turn, loc1;
    @   ensures flag1 && turn == 2 && loc1 == WAIT;
    @*/
  void request1() {
    flag1 = true;
    turn = 2;
    loc1 = WAIT;
  }

  /*@ public normal_behavior
    @   requires loc1 == WAIT && (!flag2 || turn == 1);
    @   assignable loc1;
    @   ensures loc1 == CS;
    @*/
  void enter1() {
    loc1 = CS;
  }

  /*@ public normal_behavior
    @   requires loc1 == CS;
    @   assignable flag1, loc1;
    @   ensures !flag1 && loc1 == IDLE;
    @*/
  void exit1() {
    flag1 = false;
    loc1 = IDLE;
  }

  /*@ public normal_behavior
    @   requires loc2 == IDLE;
    @   assignable flag2, turn, loc2;
    @   ensures flag2 && turn == 1 && loc2 == WAIT;
    @*/
  void request2() {
    flag2 = true;
    turn = 1;
    loc2 = WAIT;
  }

  /*@ public normal_behavior
    @   requires loc2 == WAIT && (!flag1 || turn == 2);
    @   assignable loc2;
    @   ensures loc2 == CS;
    @*/
  void enter2() {
    loc2 = CS;
  }

  /*@ public normal_behavior
    @   requires loc2 == CS;
    @   assignable flag2, loc2;
    @   ensures !flag2 && loc2 == IDLE;
    @*/
  void exit2() {
    flag2 = false;
    loc2 = IDLE;
  }

  /*@ public normal_behavior
    @   ensures \result == !(loc1 == CS && loc2 == CS);
    @   pure
    @*/
  boolean isSafe() {
    return !(loc1 == CS && loc2 == CS);
  }
}

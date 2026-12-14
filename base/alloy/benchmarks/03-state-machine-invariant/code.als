module code

enum Proc { P1, P2 }
enum Loc { Idle, Wait, CS }

fun other[p: Proc]: one Proc {
  p = P1 implies P2 else P1
}

one sig Mutex {
  var flag: set Proc,
  var turn: one Proc,
  var loc: Proc -> one Loc
}

fact init {
  no Mutex.flag
  Mutex.turn = P1
  Mutex.loc = Proc -> Idle
}

pred request[p: Proc] {
  Mutex.loc[p] = Idle
  Mutex.flag' = Mutex.flag + p
  Mutex.turn' = other[p]
  Mutex.loc' = Mutex.loc ++ (p -> Wait)
}

pred enterCS[p: Proc] {
  Mutex.loc[p] = Wait
  (other[p] not in Mutex.flag or Mutex.turn = p)
  Mutex.flag' = Mutex.flag
  Mutex.turn' = Mutex.turn
  Mutex.loc' = Mutex.loc ++ (p -> CS)
}

pred exitCS[p: Proc] {
  Mutex.loc[p] = CS
  Mutex.flag' = Mutex.flag - p
  Mutex.turn' = Mutex.turn
  Mutex.loc' = Mutex.loc ++ (p -> Idle)
}

pred stutter {
  Mutex.flag' = Mutex.flag
  Mutex.turn' = Mutex.turn
  Mutex.loc' = Mutex.loc
}

fact traces {
  always (
    stutter or
    some p: Proc | request[p] or enterCS[p] or exitCS[p]
  )
}

pred mutualExclusion {
  not (Mutex.loc[P1] = CS and Mutex.loc[P2] = CS)
}

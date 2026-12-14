# Each clause has its own variable scope; caller's Base does not shadow base_value(10).
base_value(10).

add_base(X, Out) :-
  base_value(Base),
  Out = fn:plus(X, Base).

caller(Out) :-
  Base = 100,
  Base != 0,
  add_base(5, Out).

% Conjecture proving existence of a valid 4-Queens placement
include('code.p').

tff(queens_exist, conjecture,
    ?[Q1:$int, Q2:$int, Q3:$int, Q4:$int]:
      valid_queens_4(Q1, Q2, Q3, Q4)).

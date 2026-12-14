% 4-Queens constraint axioms in TPTP Typed First-Order Form with Arithmetic (TFF)

tff(in_board_type, type, in_board: $int > $o).
tff(valid_queens_4_type, type, valid_queens_4: ($int * $int * $int * $int) > $o).

tff(in_board_def, axiom,
    ![Col:$int]:
      ( in_board(Col) <=> ( $lesseq(1, Col) & $lesseq(Col, 4) ) )).

tff(valid_queens_4_def, axiom,
    ![Q1:$int, Q2:$int, Q3:$int, Q4:$int]:
      ( valid_queens_4(Q1, Q2, Q3, Q4)
      <=> ( in_board(Q1) & in_board(Q2) & in_board(Q3) & in_board(Q4)
          & Q1 != Q2 & Q1 != Q3 & Q1 != Q4
          & Q2 != Q3 & Q2 != Q4 & Q3 != Q4
          & $sum(Q1, 1) != $sum(Q2, 2) & $sum(Q1, 2) != $sum(Q2, 1)
          & $sum(Q1, 1) != $sum(Q3, 3) & $sum(Q1, 3) != $sum(Q3, 1)
          & $sum(Q1, 1) != $sum(Q4, 4) & $sum(Q1, 4) != $sum(Q4, 1)
          & $sum(Q2, 2) != $sum(Q3, 3) & $sum(Q2, 3) != $sum(Q3, 2)
          & $sum(Q2, 2) != $sum(Q4, 4) & $sum(Q2, 4) != $sum(Q4, 2)
          & $sum(Q3, 3) != $sum(Q4, 4) & $sum(Q3, 4) != $sum(Q4, 3) ) )).

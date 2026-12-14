thf(divides_type, type, divides: $int > ($int > $o)).
thf(divides_def, axiom,
    ![A: $int, B: $int]:
      ( (divides @ A @ B) <=> ($remainder_e(B, A) = 0) ) ).

% Higher-order @ and logical/equality operators apply in infix position
thf(divides_check, conjecture,
    (divides @ 3 @ 12) & ~ (divides @ 5 @ 12) ).

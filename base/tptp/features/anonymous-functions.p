thf(make_adder_type, type, make_adder: $int > ($int > $int)).
thf(add_five_type, type, add_five: $int > $int).

% THF lambda ^[X: $int] captures Step lexically
thf(make_adder_def, axiom,
    ![Step: $int]:
      ( (make_adder @ Step) = (^[X: $int]: $sum(X, Step)) ) ).

thf(add_five_def, axiom, add_five = (make_adder @ 5)).

thf(add_five_check, conjecture, (add_five @ 7) = 12 ).

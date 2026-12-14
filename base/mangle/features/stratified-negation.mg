employee("Ada").
employee("Ben").
employee("Cam").
manager("Ada").

# Stratum 0 resolves manager/1 before stratum 1 evaluates !manager(X).
non_manager(X) :-
  employee(X),
  !manager(X).

# Unstratifiable cyclic negation such as self(X) :- !self(X) is rejected.

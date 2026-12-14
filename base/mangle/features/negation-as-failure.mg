bird(/robin).
bird(/penguin).
flightless(/penguin).

# Succeeds for /robin because flightless(/robin) fails; fails for /penguin.
can_fly(X) :-
  bird(X),
  !flightless(X).

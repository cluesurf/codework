model SynchronousInstants
  Clock tick = Clock(1.0);
  Boolean ready;
  Boolean done;
equation
  // Branch A emits ready at tick 0
  ready = sample(true, tick);
  // Branch B reacts instantaneously in the same logical tick
  done = ready;
end SynchronousInstants;

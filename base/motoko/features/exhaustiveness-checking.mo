type TrafficLight = {
  #red;
  #yellow;
  #green;
};

func nextLight(light : TrafficLight) : TrafficLight {
  // Omitting any variant triggers a compile-time non-exhaustive match diagnostic.
  switch (light) {
    case (#red) { #green };
    case (#green) { #yellow };
    case (#yellow) { #red };
  }
};

assert (nextLight(#red) == #green);
assert (nextLight(#green) == #yellow);
assert (nextLight(#yellow) == #red);

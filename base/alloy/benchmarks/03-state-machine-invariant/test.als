module test

open code

assert safetyInvariant {
  always mutualExclusion
}

check safetyInvariant for 10 steps

module ExhaustivenessChecking

type traffic_light =
  | Red
  | Yellow
  | Green

let next_light (light : traffic_light) : traffic_light =
  match light with
  | Red -> Green
  | Green -> Yellow
  | Yellow -> Red

// Omitting any constructor without a fallback raises a compile-time
// incomplete-pattern-match error.

let verify_exhaustive () : Lemma
  (next_light Red == Green /\ next_light Yellow == Red) = ()

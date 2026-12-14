module UnicodeIdentifiers

open FStar.Real

let circle_area (radius : real) : real =
  let π = 3.14159R in
  let δ = radius *. radius in
  π *. δ

let area_two : real = circle_area 2.0R
let area_one : real = circle_area 1.0R

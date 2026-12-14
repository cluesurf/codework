open HolKernel boolLib bossLib realTheory realLib;

val circleArea_def = Define `
  circleArea (radius : real) =
    let π = (314159 : real) / 100000;
        δ = radius * radius
    in
      π * δ
`;

val area_two = prove (
  ``circleArea 2 = (1256636 : real) / 100000``,
  rw [circleArea_def] >> REAL_ARITH_TAC
);

val area_one = prove (
  ``circleArea 1 = (314159 : real) / 100000``,
  rw [circleArea_def] >> REAL_ARITH_TAC
);

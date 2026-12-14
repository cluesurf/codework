(* Interval propagates guaranteed real enclosure bounds through arithmetic *)
a = Interval[{1.0, 2.0}];
b = Interval[{3.0, 4.0}];

sumInterval = a + b;
productInterval = a * b;
combined = a * b - a;

Print[sumInterval];                                 (* Interval[{4., 6.}] *)
Print[productInterval];                             (* Interval[{3., 8.}] *)
Print[IntervalMemberQ[combined, 1.5 * 3.5 - 1.5]]; (* True *)

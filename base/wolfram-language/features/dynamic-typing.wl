(* Runtime values carry their own heads so a variable can hold any type *)
dynamicSequence[] := Module[{slot = 10, firstResult, secondResult},
  firstResult = slot + 5;
  slot = "ten";
  secondResult = StringLength[slot];
  {firstResult, secondResult}
];

Print[dynamicSequence[]]; (* {15, 3} *)

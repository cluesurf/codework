(* Sample from a symbolic BernoulliDistribution and record trace log probability *)
sampleTrace[distribution_, site_String] := Module[{draw, logProbability},
  draw = RandomVariate[distribution];
  logProbability = Log[PDF[distribution, draw]];
  <|"site" -> site, "value" -> (draw == 1), "logProbability" -> logProbability|>
];

SeedRandom[42];
trace = sampleTrace[BernoulliDistribution[0.5], "heads"];
Print[trace];

Get[FileNameJoin[{DirectoryName[$InputFileName], "code.wl"}]];

small = PrimeSieveSummary[10];
If[small =!= {4, 7, 17},
  Print["FAIL N=10 got ", small];
  Exit[1];
];

limit = If[Length[$ScriptCommandLine] >= 2,
  ToExpression[$ScriptCommandLine[[2]]],
  10000
];

result = PrimeSieveSummary[limit];
If[limit == 10000 && result =!= {1229, 9973, 5736396},
  Print["FAIL N=10000 got ", result];
  Exit[1];
];

Print[StringRiffle[ToString /@ result, " "]];

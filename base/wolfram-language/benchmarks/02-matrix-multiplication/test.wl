Get[FileNameJoin[{DirectoryName[$InputFileName], "code.wl"}]];

formatSix[x_] := ToString[NumberForm[N[x], {Infinity, 6}, ExponentFunction -> (Null &)]];

matrixA = {{1., 2., 3.}, {4., 5., 6.}, {7., 8., 9.}};
matrixB = {{9., 8., 7.}, {6., 5., 4.}, {3., 2., 1.}};
summary = MatrixMultiplySummary[matrixA, matrixB];

If[Abs[summary["trace"] - 189.] > 10^-4 ||
   Abs[summary["sum"] - 621.] > 10^-4 ||
   Max[Abs[summary["corners"] - {30., 69., 90.}]] > 10^-4,
  Print["FAIL matrix summary mismatch"];
  Exit[1];
];

Print["size ", summary["size"]];
Print["trace ", formatSix[summary["trace"]]];
Print["sum ", formatSix[summary["sum"]]];
Print["corners ", StringRiffle[formatSix /@ summary["corners"], " "]];

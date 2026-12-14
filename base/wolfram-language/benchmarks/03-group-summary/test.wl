Get[FileNameJoin[{DirectoryName[$InputFileName], "code.wl"}]];

formatSix[x_] := ToString[NumberForm[N[x], {Infinity, 6}, ExponentFunction -> (Null &)]];

observations = {
  {"alpha", 10.0}, {"alpha", 12.0}, {"alpha", 14.0}, {"alpha", 16.0}, {"alpha", 18.0},
  {"beta", 2.0}, {"beta", 4.0}, {"beta", 6.0}, {"beta", 8.0},
  {"gamma", 100.0}, {"gamma", 100.0}, {"gamma", 106.0}
};

rows = GroupSummary[observations];
If[Length[rows] != 3 ||
   rows[[1]]["count"] != 5 || Abs[rows[[1]]["mean"] - 14.0] > 10^-6 ||
   rows[[2]]["count"] != 4 || Abs[rows[[2]]["median"] - 5.0] > 10^-6 ||
   rows[[3]]["count"] != 3 || Abs[rows[[3]]["median"] - 100.0] > 10^-6,
  Print["FAIL group summary mismatch"];
  Exit[1];
];

Do[
  Print[
    row["category"], " ",
    row["count"], " ",
    formatSix[row["mean"]], " ",
    formatSix[row["median"]], " ",
    formatSix[row["stddev"]]
  ],
  {row, rows}
];

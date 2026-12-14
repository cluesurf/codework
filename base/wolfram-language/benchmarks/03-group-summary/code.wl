GroupSummary[rows_List] := Module[
  {grouped},
  grouped = KeySort[GroupBy[rows, First -> Last]];
  KeyValueMap[
    Function[{category, values},
      <|
        "category" -> category,
        "count" -> Length[values],
        "mean" -> N[Mean[values]],
        "median" -> N[Median[values]],
        "stddev" -> If[Length[values] <= 1, 0.0, N[StandardDeviation[values]]]
      |>
    ],
    grouped
  ]
];

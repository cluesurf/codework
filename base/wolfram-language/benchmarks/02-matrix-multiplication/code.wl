MatrixMultiplySummary[matrixA_?MatrixQ, matrixB_?MatrixQ] := Module[
  {dimension, product, midIndex, traceValue, sumValue},
  dimension = Length[matrixA];
  product = N[matrixA] . N[matrixB];
  traceValue = Tr[product];
  sumValue = Total[product, 2];
  midIndex = Quotient[dimension, 2] + 1;
  <|
    "size" -> dimension,
    "trace" -> traceValue,
    "sum" -> sumValue,
    "corners" -> {product[[1, 1]], product[[midIndex, midIndex]], product[[dimension, dimension]]}
  |>
];

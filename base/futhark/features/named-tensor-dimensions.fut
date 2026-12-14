-- Named size parameters `[feature]` and `[batch]` are checked statically:
-- adding `[feature][batch]f64` and `[batch][feature]f64` without transposing fails.
def add_aligned [feature] [batch]
                (a: [feature][batch]f64)
                (b: [feature][batch]f64) : [feature][batch]f64 =
  map2 (map2 (+)) a b

def sum_over_feature [feature] [batch] (weights: [feature][batch]f64) : [batch]f64 =
  map (reduce (+) 0.0) (transpose weights)

entry main [feature] [batch]
           (weights: [feature][batch]f64)
           (transposed_bias: [batch][feature]f64) : [batch]f64 =
  let combined = add_aligned weights (transpose transposed_bias)
  in sum_over_feature combined

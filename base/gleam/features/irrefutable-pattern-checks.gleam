import gleam/option.{type Option, None, Some}

pub fn extract_total(pair: #(Int, Int), maybe: Option(Int)) -> #(Int, Int, Int) {
  // Total tuple destructuring compiles directly in `let`.
  let #(x, y) = pair

  // `let Some(value) = maybe` fails at compile time because Option is refutable;
  // refutable patterns must be handled with `case` or explicit `let assert`.
  let resolved = case maybe {
    Some(value) -> value
    None -> 0
  }
  #(x, y, resolved)
}

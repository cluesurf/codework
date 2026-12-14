# Gleam Errors

Failure representation propagation cleanup and recovery protocols.

## Result types

- Feature slug: `result-types`
- Support: built in

Represent success and failure as tagged alternatives.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in
- Reference: https://tour.gleam.run

Result(ok, err) flattened via use and result.try.

```rust
import gleam/int
import gleam/result

pub fn parse_port(raw: String) -> Result(Int, String) {
  use port <- result.try(
    int.parse(raw) |> result.replace_error("invalid_number"),
  )
  case port >= 1 && port <= 65_535 {
    True -> Ok(port)
    False -> Error("out_of_range")
  }
}
```

Tradeoff: Readers unfamiliar with use need to recognize that the rest of the block becomes a callback.

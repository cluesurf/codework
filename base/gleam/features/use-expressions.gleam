import gleam/dict.{type Dict}
import gleam/int
import gleam/result

pub fn load_port(environment: Dict(String, String)) -> Result(Int, String) {
  use raw <- result.try(
    dict.get(environment, "PORT")
    |> result.replace_error("missing"),
  )
  use port <- result.try(
    int.parse(raw)
    |> result.replace_error("invalid"),
  )
  Ok(port)
}

pub fn demo() -> #(Result(Int, String), Result(Int, String)) {
  let present = dict.from_list([#("PORT", "8080")])
  #(load_port(present), load_port(dict.new()))
}

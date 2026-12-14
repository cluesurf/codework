import gleam/erlang/process

pub fn sum_spawned_products() -> Result(Int, Nil) {
  let inbox = process.new_subject()
  let _first = process.spawn(fn() { process.send(inbox, 6 * 7) })
  let _second = process.spawn(fn() { process.send(inbox, 3 * 5) })

  case
    process.receive(inbox, within: 1000),
    process.receive(inbox, within: 1000)
  {
    Ok(left), Ok(right) -> Ok(left + right)
    _, _ -> Error(Nil)
  }
}

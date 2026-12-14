import gleam/erlang/process.{type Subject}
import gleam/list

fn drain(
  inbox: Subject(#(String, Int)),
  remaining: Int,
  collected: List(Int),
) -> List(Int) {
  case remaining <= 0 {
    True -> list.reverse(collected)
    False ->
      case process.receive(inbox, within: 1000) {
        Ok(#(_, value)) -> drain(inbox, remaining - 1, [value, ..collected])
        Error(Nil) -> list.reverse(collected)
      }
  }
}

pub fn drain_mailbox() -> List(Int) {
  let inbox = process.new_subject()
  process.send(inbox, #("first", 1))
  process.send(inbox, #("second", 2))
  process.send(inbox, #("third", 3))
  drain(inbox, 3, [])
}

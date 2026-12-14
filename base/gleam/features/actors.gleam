import gleam/erlang/process.{type Subject}
import gleam/otp/actor
import gleam/result

pub type CounterMessage {
  Increment
  GetCount(reply_with: Subject(Int))
}

fn handle_message(count: Int, message: CounterMessage) -> actor.Next(Int, CounterMessage) {
  case message {
    Increment -> actor.continue(count + 1)
    GetCount(reply) -> {
      process.send(reply, count)
      actor.continue(count)
    }
  }
}

pub fn run_counter() -> Result(Int, actor.StartError) {
  let builder = actor.new(0) |> actor.on_message(handle_message)
  use started <- result.try(actor.start(builder))
  process.send(started.data, Increment)
  process.send(started.data, Increment)
  Ok(process.call(started.data, waiting: 1000, sending: GetCount))
}

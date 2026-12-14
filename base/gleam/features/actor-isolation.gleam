import gleam/erlang/process.{type Subject}
import gleam/otp/actor
import gleam/result

pub type CounterMessage {
  Increment(delta: Int)
  Current(reply_with: Subject(Int))
}

fn handle_message(state: Int, message: CounterMessage) -> actor.Next(Int, CounterMessage) {
  case message {
    Increment(delta) -> actor.continue(state + delta)
    Current(client) -> {
      process.send(client, state)
      actor.continue(state)
    }
  }
}

pub fn run_actor_counter() -> Result(Int, actor.StartError) {
  let builder = actor.new(0) |> actor.on_message(handle_message)
  use started <- result.try(actor.start(builder))
  // Callers interact only via the typed Subject; private state cannot be read directly.
  process.send(started.data, Increment(3))
  process.send(started.data, Increment(4))
  Ok(process.call(started.data, waiting: 1000, sending: Current))
}

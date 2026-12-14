import gleam/erlang/process.{type Name, type Subject}
import gleam/otp/actor
import gleam/otp/static_supervisor as supervisor
import gleam/otp/supervision

pub type CounterMessage {
  Crash
  ReadState(reply_with: Subject(Int))
}

fn handle_counter(state: Int, message: CounterMessage) -> actor.Next(Int, CounterMessage) {
  case message {
    Crash -> panic as "simulated worker failure"
    ReadState(reply) -> {
      process.send(reply, state)
      actor.continue(state)
    }
  }
}

pub fn start_supervisor(name: Name(CounterMessage)) {
  let child = supervision.worker(fn() {
    actor.new(0) |> actor.named(name) |> actor.on_message(handle_counter) |> actor.start
  })
  // OneForOne restarts only the crashed worker in clean initial state 0.
  supervisor.new(supervisor.OneForOne) |> supervisor.add(child) |> supervisor.start
}

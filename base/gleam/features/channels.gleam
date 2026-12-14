import gleam/erlang/process

pub fn channel_round_trip() -> Result(Int, Nil) {
  let channel: process.Subject(Int) = process.new_subject()
  let _worker =
    process.spawn(fn() {
      process.send(channel, 21)
    })
  case process.receive(channel, within: 1000) {
    Ok(value) -> Ok(value * 2)
    Error(Nil) -> Error(Nil)
  }
}

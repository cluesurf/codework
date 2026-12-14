import gleam/erlang/process

pub fn isolated_transfer() -> Result(List(Int), Nil) {
  let parent = process.new_subject()
  let reply = process.new_subject()

  let _worker_b =
    process.spawn(fn() {
      let inbox = process.new_subject()
      process.send(parent, inbox)
      case process.receive(inbox, within: 1000) {
        Ok(received) -> process.send(reply, received)
        Error(Nil) -> Nil
      }
    })

  let assert Ok(worker_b_inbox) = process.receive(parent, within: 1000)
  let _worker_a =
    process.spawn(fn() {
      // Sending copies the immutable list into worker_b's private heap.
      process.send(worker_b_inbox, [1, 2, 3])
    })

  process.receive(reply, within: 1000)
}

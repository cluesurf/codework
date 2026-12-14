(* Uses the standard threads [Event] module for synchronous typed channels. *)
let channel_round_trip input =
  let channel : int Event.channel = Event.new_channel () in
  let producer =
    Thread.create (fun () -> Event.sync (Event.send channel input)) ()
  in
  let received = Event.sync (Event.receive channel) in
  Thread.join producer;
  received * 2

let () =
  let result = channel_round_trip 21 in
  assert (result = 42);
  Printf.printf "%d\n" result

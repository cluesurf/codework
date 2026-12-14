import Std.Sync.Channel

def channelRoundTrip : IO Nat := do
  let ch : Std.Channel Nat ← Std.Channel.new
  let producer ← IO.asTask (ch.sync.send 21)
  let received ← ch.sync.recv
  let _ ← IO.ofExcept producer.get
  pure (received * 2)

def main : IO Unit := do
  IO.println (← channelRoundTrip)

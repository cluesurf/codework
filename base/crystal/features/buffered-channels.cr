def send_and_drain_buffered : Array(Int32)
  channel = Channel(Int32).new(2)
  channel.send(10)
  channel.send(20)
  [channel.receive, channel.receive]
end

puts send_and_drain_buffered.inspect

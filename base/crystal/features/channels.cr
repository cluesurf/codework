channel = Channel(Int32).new

spawn do
  channel.send(21)
end

result = channel.receive * 2
puts result

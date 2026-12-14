def run_two_step_fiber : Array(String)
  channel = Channel(String).new

  spawn do
    channel.send("step1")
    channel.send("step2")
  end

  [channel.receive, channel.receive]
end

puts run_two_step_fiber.inspect

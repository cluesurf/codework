def select_ready_channel : String
  ch_a = Channel(String).new(1)
  ch_b = Channel(String).new(1)
  ch_a.send("readyA")

  select
  when msg = ch_a.receive
    msg
  when msg = ch_b.receive
    msg
  end
end

puts select_ready_channel

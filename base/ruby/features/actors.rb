counter = Ractor.new do
  count = 0
  loop do
    message = Ractor.receive
    case message
    when :increment
      count += 1
    when Array
      reply_port = message[1]
      reply_port.send(count)
    when :stop
      break
    end
  end
end

counter.send(:increment)
counter.send(:increment)
counter.send([:get_count, Ractor.current])
puts Ractor.receive
counter.send(:stop)

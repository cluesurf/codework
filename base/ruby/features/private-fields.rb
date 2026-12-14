class SecretCounter
  def initialize
    @count = 0
  end

  def next_value
    @count += 1
  end
end

counter = SecretCounter.new
puts counter.next_value
puts counter.next_value

begin
  counter.count
rescue NoMethodError => error
  puts error.class
end

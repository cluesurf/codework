class SecretCounter
  def initialize
    @count = 0
  end

  def next : Int32
    @count += 1
  end
end

counter = SecretCounter.new
puts counter.next
puts counter.next
# Instance variable @count cannot be read or written from outside SecretCounter.

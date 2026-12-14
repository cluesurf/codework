module Timestamped
  def tag(text)
    "[2026] #{text}"
  end
end

class Note
  include Timestamped
end

class Alert
  include Timestamped
end

puts Note.new.tag("hello")
puts Alert.new.tag("disk")

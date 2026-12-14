atomic = /a(?>bc|b)c/
standard = /a(bc|b)c/

puts atomic.match?("abc")
puts standard.match?("abc")
puts atomic.match?("abcc")

def find_nick(id : Int32) : String?
  id == 1 ? "ada" : nil
end

def nick_length(id : Int32) : Int32
  if nick = find_nick(id)
    nick.size
  else
    0
  end
end

puts nick_length(1)
puts nick_length(9)

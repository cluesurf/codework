def display_name(nickname)
  nickname.nil? ? "guest" : nickname
end

nickname = nil
puts display_name(nickname)
puts display_name("Ada")
puts display_name("").inspect

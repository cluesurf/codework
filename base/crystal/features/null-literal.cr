def display_name(nickname : String?) : String
  nickname.nil? ? "guest" : nickname
end

nickname : String? = nil
puts display_name(nickname)
puts display_name("Ada")

def format_id(id : Int32 | String) : String
  case id
  in Int32
    "##{id}"
  in String
    "@#{id}"
  end
end

puts format_id(42)
puts format_id("ada")

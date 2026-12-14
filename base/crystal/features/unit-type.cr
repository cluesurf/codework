def record_ping : Nil
  nil
end

def verify_unit : Bool
  done = record_ping
  done == nil
end

puts verify_unit

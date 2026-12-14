def record_sign(n : Int32, log : Array(String)) : Nil
  if n > 0
    log << "pos"
  elsif n == 0
    log << "zero"
  else
    log << "neg"
  end
end

log = [] of String
record_sign(4, log)
record_sign(0, log)
record_sign(-9, log)
puts log.inspect

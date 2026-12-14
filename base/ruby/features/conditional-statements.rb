def record_sign(number, log)
  if number > 0
    log << "pos"
  elsif number == 0
    log << "zero"
  else
    log << "neg"
  end
end

[4, 0, -9].each do |value|
  log = []
  record_sign(value, log)
  p log
end

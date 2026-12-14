def fail(message : String) : NoReturn
  raise message
end

def require_positive(n : Int32) : Int32
  if n > 0
    n
  else
    fail("expected positive integer")
  end
end

puts require_positive(8)

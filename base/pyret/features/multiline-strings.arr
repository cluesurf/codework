address = ```Line 1
Line 2```

check:
  string-contains(address, "\n") is true
  address is "Line 1\nLine 2"
end

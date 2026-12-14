def handle(event)
  case event
  in { type: "click", x: x }
    x
  else
    -1
  end
end

puts handle({ type: "click", x: 42, y: 9 })
puts handle({ type: "hover", x: 10 })

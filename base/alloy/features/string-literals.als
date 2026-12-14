one sig Message {
  greeting: one String
}

fact {
  Message.greeting = "Hello, \"world\"\n"
}

pred hasGreeting {
  some Message.greeting
}

run hasGreeting for 1

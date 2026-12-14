// Alloy models compile and execute through the JVM-hosted Kodkod solver
one sig Program {
  greeting: one String
}

fact {
  Program.greeting = "Hello, Ada!"
}

run { Program.greeting = "Hello, Ada!" } for 1

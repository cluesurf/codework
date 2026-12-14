// Service interface contract extended by a concrete service
service Greeter {
  string greet(1: required string name),
}

service FriendlyGreeter extends Greeter {
  string greetLoudly(1: required string name),
}

interface val Greeter
  fun greet(name: String): String

class val FriendlyGreeter
  fun greet(name: String): String =>
    "Hello, " + name + "!"

primitive Welcome
  fun run(greeter: Greeter): String =>
    greeter.greet("Ada")

actor Main
  new create(env: Env) =>
    env.out.print(Welcome.run(FriendlyGreeter)) // Hello, Ada!

primitive Greeter
  fun greet(name: String, punctuation: String = "!"): String =>
    "Hello, " + name + punctuation

actor Main
  new create(env: Env) =>
    env.out.print(Greeter.greet("Ada"))      // Hello, Ada!
    env.out.print(Greeter.greet("Ada", "?")) // Hello, Ada?

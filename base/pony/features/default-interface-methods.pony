interface val Greeter
  fun name(): String
  fun welcome(): String => "Hello, " + name()

class val PlainGreeter is Greeter
  let _name: String
  new val create(name': String) => _name = name'
  fun name(): String => _name

class val FormalGreeter is Greeter
  let _name: String
  new val create(name': String) => _name = name'
  fun name(): String => _name
  fun welcome(): String => "Greetings, Dr. " + _name

actor Main
  new create(env: Env) =>
    env.out.print(PlainGreeter("Mia").welcome())  // Hello, Mia
    env.out.print(FormalGreeter("Mia").welcome()) // Greetings, Dr. Mia

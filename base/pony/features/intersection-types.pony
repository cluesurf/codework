interface val Named
  fun name(): String

interface val Aged
  fun age(): U32

class val Person
  let _name: String
  let _age: U32

  new val create(name': String, age': U32) =>
    _name = name'
    _age = age'

  fun name(): String => _name
  fun age(): U32 => _age

primitive Badges
  fun badge(person: (Named & Aged)): String =>
    person.name() + " (" + person.age().string() + ")"

actor Main
  new create(env: Env) =>
    env.out.print(Badges.badge(Person("Ada", 36))) // Ada (36)

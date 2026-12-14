module greeting

sig Person {
  name: one String
}

fun greet[person: Person]: String {
  person.name
}

pred showGreeting[person: Person] {
  some greet[person]
}

run showGreeting for 2

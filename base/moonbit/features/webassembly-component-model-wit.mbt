// WIT interface generated via `wit-bindgen moonbit`:
//   interface greeter {
//     record person { name: string, age: u32 }
//     greet: func(p: person) -> string;
//   }
pub struct Person {
  name : String
  age : UInt
}

pub fn greet(person : Person) -> String {
  "Hello, \{person.name} (\{person.age})"
}

fn main {
  let ada : Person = { name: "Ada", age: 36U }
  println(greet(ada))
}

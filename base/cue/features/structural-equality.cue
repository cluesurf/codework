// Built-in == compares nested structs and lists recursively by value.
first:  {tag: "a", items: [1, 2]}
second: {tag: "a", items: [1, 2]}
other:  {tag: "a", items: [1, 3]}

sameStructure:      first == second // true
differentStructure: first == other  // false

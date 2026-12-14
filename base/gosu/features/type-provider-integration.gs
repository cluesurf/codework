// Gosu's Open Type System (ITypeLoader) exposes external CSV or JSON schemas
// on the classpath directly as statically checked Gosu types without codegen.
// Given a schema sample people.csv containing:
//   name,age
//   Ada,36
uses sample.People

var rows = People.parse("name,age\nAda,36")
var firstRow = rows.first()
print("${firstRow.Name}:${firstRow.Age}")
// firstRow.UnknownField // compile error: member not found on provided type

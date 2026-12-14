// Executes on the Java Virtual Machine via: java -jar cql.jar hello.cql
typeside Ty = literal { imports sql }

schema Hello = literal : Ty {
  entities Message
  attributes text : Message -> Varchar
}

instance Run = literal : Hello {
  generators m : Message
  equations m.text = "Hello, Ada!"
}

// Run directly with the CQL interpreter: java -jar cql.jar hello.cql
typeside Ty = literal { imports sql }

schema Hello = literal : Ty {
  entities Greeting
  attributes text : Greeting -> Varchar
}

instance I = literal : Hello {
  generators g : Greeting
  equations g.text = "Hello, Ada!"
}

typeside Ty = literal {
  imports sql
}

schema MsgSchema = literal : Ty {
  entities Msg
  attributes greeting : Msg -> Varchar
}

instance I = literal : MsgSchema {
  generators m : Msg
  equations m.greeting = "Hello, \"world\"\n"
}

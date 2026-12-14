Box <: object(state:string = "initial")
store(state)

[tryUpdate(b:Box) : string ->
  choice(),
  b.state := "tentative",
  if (b.state != "accepted") backtrack(),
  b.state] // restored to "initial"

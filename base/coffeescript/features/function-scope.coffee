pickLabel = (flag) ->
  if flag
    label = "active"
  else
    label = "idle"
  label

console.log pickLabel(true), pickLabel(false)

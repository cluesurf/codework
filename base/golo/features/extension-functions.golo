module demo.ExtensionFunctions

augment java.lang.String {
  function words = |this| -> this: split("\\s+")
}

function main = |args| {
  let parts = "alpha beta gamma": words()
  println(parts: length())
}

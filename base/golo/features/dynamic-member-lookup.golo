module demo.DynamicMemberLookup

function jsonBag = |entries| -> DynamicObject()
  : fallback(|this, name, args...| -> entries: get(name))

function main = |args| {
  let bag = jsonBag(map[["host", "localhost"], ["port", "8080"]])
  println([bag: host(), bag: missing()])
}

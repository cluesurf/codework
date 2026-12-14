module demo.OptionalChaining

function cityOf = |user| -> user?: profile()?: city() orIfNull "unknown"

function main = |args| {
  let alice = DynamicObject(): define("profile", DynamicObject(): define("city", "Lyon"))
  let bob = DynamicObject(): define("profile", null)
  println([cityOf(alice), cityOf(bob), cityOf(null)])
}

module demo.PrototypeDelegation

function main = |args| {
  let vehicle = DynamicObject()
    : define("wheels", 4)
    : define("describe", |this| -> this: wheels() + " wheels")
  let bike = DynamicObject()
    : fallback(vehicle)
    : define("wheels", 2)
  println([vehicle: describe(), bike: describe()])
}

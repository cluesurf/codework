module demo.AnonymousFunctions

function makeAdder = |step| -> |x| -> x + step

function main = |args| {
  let addFive = makeAdder(5)
  println(addFive(7))
}

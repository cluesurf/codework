module demo.LexicalScope

let base = 10

function addBase = |x| -> x + base

function caller = || {
  let base = 100
  return addBase(5)
}

function main = |args| {
  println(caller())
}

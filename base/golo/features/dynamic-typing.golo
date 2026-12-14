module demo.DynamicTyping

function main = |args| {
  var slot = 10
  let added = slot + 5
  slot = "ten"
  let len = slot: length()
  println([added, len])
}

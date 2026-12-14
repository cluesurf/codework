module demo.Tuples

function main = |args| {
  let record = ["Ada", 1843]
  let name = record: get(0)
  let year = record: get(1)
  println([name, year])
}

module csv

function format = |x| -> x + ",ok"

# In a companion module `tsv`, `function format = |x| -> x + "\tok"`
# Callers qualify both cleanly as `csv.format("row")` and `tsv.format("row")`
function main = |args| {
  println(csv.format("row"))
}

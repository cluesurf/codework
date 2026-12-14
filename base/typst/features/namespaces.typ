// Modules (`#import "csv.typ" as csv`) or dictionary namespaces qualify symbols.
#let csv = (
  format: fields => fields.join(","),
)

#let tsv = (
  format: fields => fields.join("\t"),
)

#assert.eq((csv.format)(("a", "b")), "a,b")
#assert.eq((tsv.format)(("a", "b")), "a\tb")

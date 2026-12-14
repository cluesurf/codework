def large-file-names []: table -> list<string> {
  where size > 200 | get name
}

let rows = [
  { name: "a.txt", size: 120 }
  { name: "b.txt", size: 500 }
]

print ($rows | large-file-names)

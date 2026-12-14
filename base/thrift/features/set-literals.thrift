// Set literal constant deduplicating repeated string members
const set<string> TAGS = [
  "red",
  "blue",
  "red",
  "green",
]

service TagService {
  i32 countUnique(1: required set<string> tags),
}

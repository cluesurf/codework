Timestamped =
  tag: (text) -> "[2026] #{text}"

class Note implements Timestamped
class Alert implements Timestamped

console.log new Note().tag "hello"
console.log new Alert().tag "disk"

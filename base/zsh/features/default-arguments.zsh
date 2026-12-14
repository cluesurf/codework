greet() {
  local name=$1
  local punctuation=${2:-!}
  print -r -- "Hello, ${name}${punctuation}"
}

greet "Ada"
greet "Ada" "?"

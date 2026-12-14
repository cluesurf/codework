integer scale=2

scaled() {
  print -r -- $(( $1 * scale ))
}

withScaleTen() {
  local -i scale=10
  scaled "$1"
}

withScaleTen 4
scaled 4

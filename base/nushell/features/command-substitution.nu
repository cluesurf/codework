def build-greeting []: nothing -> string {
  let word = (^echo "hello" | str trim)
  $"($word) world"
}

print (build-greeting)

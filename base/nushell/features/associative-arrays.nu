def lookup-updated-score [name: string]: nothing -> int {
  let scores = (
    { ada: 95, lin: 88, sam: 91 }
    | update lin 92
  )
  $scores | get $name
}

print (lookup-updated-score "lin")
print (lookup-updated-score "ada")

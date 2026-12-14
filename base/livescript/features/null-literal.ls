nickname = null

display-name = (name) ->
  if name is null then "guest" else name

console.log display-name nickname
console.log display-name ""

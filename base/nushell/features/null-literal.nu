def display-name [nickname: any]: nothing -> string {
  if $nickname == null {
    "guest"
  } else {
    $nickname | into string
  }
}

let nickname = null
print (display-name $nickname)
print (display-name "Ada")

#let nickname = none

#let display-name(name) = {
  if name == none {
    "guest"
  } else {
    name
  }
}

#assert.eq(display-name(nickname), "guest")
#assert.eq(display-name("Ada"), "Ada")
#assert.eq(display-name(""), "")

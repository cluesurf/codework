make_dog <- function() {
  list(speak = function() "woof")
}

make_robot <- function() {
  list(speak = function() "beep")
}

announce <- function(speaker) {
  speaker$speak()
}

print(announce(make_dog()))
print(announce(make_robot()))

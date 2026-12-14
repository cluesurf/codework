apply_twice <- function(fn, value) {
  fn(fn(value))
}

print(apply_twice(function(x) x + 3L, 4L))
print(apply_twice(function(x) x * 2L, 3L))

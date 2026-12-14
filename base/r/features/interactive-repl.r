# Interactive session: R --vanilla
# > x <- 21L
# > x * 2L
# [1] 42
session <- new.env(parent = baseenv())
eval(parse(text = "x <- 21L"), envir = session)
result <- eval(parse(text = "x * 2L"), envir = session)
print(result)

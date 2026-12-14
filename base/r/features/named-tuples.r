point <- list(x = 3L, y = 4L)
x_value <- point$x
y_value <- point[[2L]]
total <- x_value + y_value

print(c(x = x_value, y = y_value, sum = total))

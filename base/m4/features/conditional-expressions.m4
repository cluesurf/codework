divert(`-1')dnl
define(`temp', `22')dnl
define(`tier', ifelse(eval(temp >= 30), 1, `hot', eval(temp >= 15), 1, `mild', `cold'))dnl
divert(`0')dnl
tier

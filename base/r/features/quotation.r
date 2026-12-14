form <- quote(1 + 2)

print(form)
print(length(form))
print(form[[1L]])
print(is.call(form))
print(eval(form))

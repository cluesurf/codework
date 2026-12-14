# Transpile with ratfor hello.r > hello.f, then compile natively with gfortran
program hello
write(*, '(A)') 'Hello, Ada!'
end

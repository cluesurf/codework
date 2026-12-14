# Transpile Ratfor to portable Fortran source: ratfor greet.r > greet.f
subroutine greet(name, out)
character*(*) name, out
out = 'Hello, ' // trim(name) // '!'
return
end

program main
character*32 msg
call greet('Ada', msg)
write(*, '(A)') trim(msg)
end

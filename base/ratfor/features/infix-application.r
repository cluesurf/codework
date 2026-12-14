# User-defined infix operator .divides. passed through Ratfor to Fortran
logical function divides(a, b)
integer a, b
return(mod(b, a) == 0)
end

program infixDemo
logical divides
interface operator(.divides.)
  module procedure divides
end interface
write(*, *) (3 .divides. 12)
end

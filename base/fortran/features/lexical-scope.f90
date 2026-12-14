program lexical_scope
  implicit none
  integer, parameter :: base = 10
  print '(I0)', call_from_shadowed_scope()
contains
  integer function add_base(x)
    integer, intent(in) :: x
    add_base = x + base
  end function add_base

  integer function call_from_shadowed_scope()
    integer :: base
    base = 100
    call_from_shadowed_scope = add_base(5)
  end function call_from_shadowed_scope
end program lexical_scope

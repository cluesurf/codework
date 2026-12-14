module scope_guard_module
  implicit none
  character(len=64) :: drop_log = ''

  type :: scope_guard
    character(len=16) :: label = ''
  contains
    final :: drop_guard
  end type scope_guard
contains
  subroutine drop_guard(self)
    type(scope_guard), intent(inout) :: self
    if (len_trim(self%label) == 0) return
    if (len_trim(drop_log) > 0) then
      drop_log = trim(drop_log) // ',drop:' // trim(self%label)
    else
      drop_log = 'drop:' // trim(self%label)
    end if
  end subroutine drop_guard
end module scope_guard_module

program deterministic_destruction
  use scope_guard_module
  implicit none
  call run_outer()
  print '(A)', trim(drop_log)
contains
  subroutine run_outer()
    type(scope_guard) :: outer
    outer%label = 'outer'
    call run_inner()
  end subroutine run_outer

  subroutine run_inner()
    type(scope_guard) :: inner
    inner%label = 'inner'
  end subroutine run_inner
end program deterministic_destruction

program block_scope
  implicit none
  integer :: inner_result, outer_result
  call block_scope_demo(inner_result, outer_result)
  print '(I0,1X,I0)', inner_result, outer_result
contains
  subroutine block_scope_demo(inner_total, outer_total)
    integer, intent(out) :: inner_total, outer_total
    integer :: total
    total = 10
    block
      integer :: total
      total = 25
      inner_total = total
    end block
    outer_total = total
  end subroutine block_scope_demo
end program block_scope

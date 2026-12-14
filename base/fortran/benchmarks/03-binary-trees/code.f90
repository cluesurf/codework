module code_module
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none

  type :: node
    type(node), pointer :: left => null()
    type(node), pointer :: right => null()
  end type node

contains

  recursive function make_tree(d) result(n)
    integer, intent(in) :: d
    type(node), pointer :: n
    allocate(n)
    if (d > 0) then
      n%left => make_tree(d - 1)
      n%right => make_tree(d - 1)
    else
      nullify(n%left)
      nullify(n%right)
    end if
  end function make_tree

  recursive function check_tree(n) result(c)
    type(node), pointer, intent(in) :: n
    integer(int64) :: c
    if (.not. associated(n%left)) then
      c = 1_int64
    else
      c = 1_int64 + check_tree(n%left) + check_tree(n%right)
    end if
  end function check_tree

  recursive subroutine free_tree(n)
    type(node), pointer, intent(inout) :: n
    if (.not. associated(n)) return
    if (associated(n%left)) call free_tree(n%left)
    if (associated(n%right)) call free_tree(n%right)
    deallocate(n)
    nullify(n)
  end subroutine free_tree

  function check_depth(depth, iterations) result(total)
    integer, intent(in) :: depth
    integer(int64), intent(in) :: iterations
    integer(int64) :: total, i
    type(node), pointer :: temp_tree

    total = 0_int64
    do i = 1_int64, iterations
      temp_tree => make_tree(depth)
      total = total + check_tree(temp_tree)
      call free_tree(temp_tree)
    end do
  end function check_depth

end module code_module

program binary_trees
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none

  type :: node
    type(node), pointer :: left => null()
    type(node), pointer :: right => null()
  end type node

  character(len=64) :: arg
  integer :: argc, ios, requested, min_depth, effective_max, stretch_depth, depth
  integer(int64) :: iterations, i, total, check_val
  type(node), pointer :: stretch_tree, long_lived, temp_tree

  requested = 14
  argc = command_argument_count()
  if (argc >= 1) then
    call get_command_argument(1, arg)
    read(arg, *, iostat=ios) requested
    if (ios /= 0) requested = 14
  end if

  min_depth = 4
  effective_max = max(min_depth + 2, requested)
  stretch_depth = effective_max + 1

  stretch_tree => make_tree(stretch_depth)
  check_val = check_tree(stretch_tree)
  call free_tree(stretch_tree)
  write(*, '(A, I0, A, A, I0)') 'stretch tree of depth ', stretch_depth, achar(9), ' check: ', check_val

  long_lived => make_tree(effective_max)

  do depth = min_depth, effective_max, 2
    iterations = ishft(1_int64, effective_max - depth + min_depth)
    total = 0_int64
    do i = 1_int64, iterations
      temp_tree => make_tree(depth)
      total = total + check_tree(temp_tree)
      call free_tree(temp_tree)
    end do
    write(*, '(I0, A, A, I0, A, A, I0)') iterations, achar(9), ' trees of depth ', depth, achar(9), ' check: ', total
  end do

  check_val = check_tree(long_lived)
  call free_tree(long_lived)
  write(*, '(A, I0, A, A, I0)') 'long lived tree of depth ', effective_max, achar(9), ' check: ', check_val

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

end program binary_trees

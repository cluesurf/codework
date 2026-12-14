program binary_trees
  use, intrinsic :: iso_fortran_env, only: int64
  use code_module
  implicit none

  character(len=64) :: arg
  integer :: argc, ios, requested, min_depth, effective_max, stretch_depth, depth
  integer(int64) :: iterations, total, check_val
  type(node), pointer :: stretch_tree, long_lived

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
    total = check_depth(depth, iterations)
    write(*, '(I0, A, A, I0, A, A, I0)') iterations, achar(9), ' trees of depth ', depth, achar(9), ' check: ', total
  end do

  check_val = check_tree(long_lived)
  call free_tree(long_lived)
  write(*, '(A, I0, A, A, I0)') 'long lived tree of depth ', effective_max, achar(9), ' check: ', check_val

end program binary_trees

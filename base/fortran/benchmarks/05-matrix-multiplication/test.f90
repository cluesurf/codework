program matrix_multiplication
  use, intrinsic :: iso_fortran_env, only: real64
  use code_module
  implicit none

  character(len=1024) :: file_path
  integer :: argc, ios, u, n, i, j
  real(real64), allocatable :: a(:,:), b(:,:)
  real(real64) :: trace, total_sum, c00, cmid, clast

  argc = command_argument_count()
  if (argc < 1) then
    write(*, '(A)') 'Usage: program <matrix_file>'
    stop 1
  end if

  call get_command_argument(1, file_path)
  open(newunit=u, file=trim(file_path), status='old', action='read', iostat=ios)
  if (ios /= 0) stop 1

  read(u, *, iostat=ios) n
  if (ios /= 0 .or. n <= 0) stop 1

  allocate(a(n, n), b(n, n))
  read(u, *) ((a(i, j), j = 1, n), i = 1, n)
  read(u, *) ((b(i, j), j = 1, n), i = 1, n)
  close(u)

  call multiply_matrices(n, a, b, trace, total_sum, c00, cmid, clast)

  write(*, '(A, I0)') 'size ', n
  write(*, '(A, A)') 'trace ', trim(format_f6(trace))
  write(*, '(A, A)') 'sum ', trim(format_f6(total_sum))
  write(*, '(A, A, 1X, A, 1X, A)') 'corners ', &
    trim(format_f6(c00)), trim(format_f6(cmid)), trim(format_f6(clast))

  deallocate(a, b)

contains

  function format_f6(val) result(res)
    real(real64), intent(in) :: val
    character(len=64) :: res, tmp
    write(tmp, '(F0.6)') val
    tmp = adjustl(tmp)
    if (tmp(1:1) == '.') then
      res = '0' // trim(tmp)
    else if (tmp(1:2) == '-.') then
      res = '-0' // trim(tmp(2:))
    else
      res = trim(tmp)
    end if
  end function format_f6

end program matrix_multiplication

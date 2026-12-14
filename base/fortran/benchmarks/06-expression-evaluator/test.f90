program expression_evaluator
  use, intrinsic :: iso_fortran_env, only: real64
  use code_module
  implicit none

  character(len=1024) :: file_path
  character(len=16384) :: raw_line
  integer :: argc, ios, u, s_pos, e_pos
  character(len=32) :: out_err
  real(real64) :: result_val

  argc = command_argument_count()
  if (argc < 1) then
    write(*, '(A)') 'Usage: program <expressions_file>'
    stop 1
  end if

  call get_command_argument(1, file_path)
  open(newunit=u, file=trim(file_path), status='old', action='read', iostat=ios)
  if (ios /= 0) stop 1

  do
    read(u, '(A)', iostat=ios) raw_line
    if (ios /= 0) exit
    call trim_ascii_bounds(raw_line, s_pos, e_pos)
    if (s_pos > e_pos) cycle
    if (raw_line(s_pos:s_pos) == '#') cycle

    call evaluate_line(raw_line(s_pos:e_pos), result_val, out_err)

    if (len_trim(out_err) > 0) then
      write(*, '(A, A)') 'error ', trim(out_err)
    else
      if (abs(result_val) < 1.0e-12_real64) result_val = 0.0_real64
      write(*, '(A, A)') 'ok ', trim(format_f6(result_val))
    end if
  end do

  close(u)

contains

  subroutine trim_ascii_bounds(str, first_pos, last_pos)
    character(len=*), intent(in) :: str
    integer, intent(out) :: first_pos, last_pos
    integer :: c
    first_pos = 1
    last_pos = len(str)
    do while (first_pos <= last_pos)
      c = iachar(str(first_pos:first_pos))
      if (c /= 32 .and. c /= 9 .and. c /= 10 .and. c /= 13) exit
      first_pos = first_pos + 1
    end do
    do while (last_pos >= first_pos)
      c = iachar(str(last_pos:last_pos))
      if (c /= 32 .and. c /= 9 .and. c /= 10 .and. c /= 13) exit
      last_pos = last_pos - 1
    end do
  end subroutine trim_ascii_bounds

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

end program expression_evaluator

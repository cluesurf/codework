program expression_evaluator
  use, intrinsic :: iso_fortran_env, only: real64
  use code_module
  implicit none

  character(len=1024) :: file_path
  character(len=4096) :: raw_line
  integer :: argc, ios, u, line_len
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
    raw_line = adjustl(raw_line)
    line_len = len_trim(raw_line)
    if (line_len == 0) cycle
    if (raw_line(1:1) == '#') cycle

    call evaluate_line(raw_line(1:line_len), result_val, out_err)

    if (len_trim(out_err) > 0) then
      write(*, '(A, A)') 'error ', trim(out_err)
    else
      if (abs(result_val) < 1.0e-12_real64) result_val = 0.0_real64
      write(*, '(A, A)') 'ok ', trim(format_f6(result_val))
    end if
  end do

  close(u)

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

end program expression_evaluator

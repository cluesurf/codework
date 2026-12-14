program image_processing
  use, intrinsic :: iso_fortran_env, only: int8, int64, real64
  use code_module
  implicit none

  character(len=1024) :: input_path, output_path, arg
  character(len=128) :: header_str
  integer :: argc, ios, u, out_w, out_h, min_byte, max_byte
  integer(int64) :: fsize, total_sum
  integer(int8), allocatable :: raw(:), out_bytes(:)
  real(real64) :: mean_val
  logical :: ok

  argc = command_argument_count()
  if (argc < 4) then
    write(*, '(A)') 'Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]'
    stop 1
  end if

  call get_command_argument(1, input_path)
  call get_command_argument(2, output_path)
  call get_command_argument(3, arg)
  read(arg, *, iostat=ios) out_w
  if (ios /= 0 .or. out_w <= 0) stop 1
  call get_command_argument(4, arg)
  read(arg, *, iostat=ios) out_h
  if (ios /= 0 .or. out_h <= 0) stop 1

  open(newunit=u, file=trim(input_path), access='stream', form='unformatted', status='old', iostat=ios)
  if (ios /= 0) stop 1
  inquire(unit=u, size=fsize)
  if (fsize <= 0_int64) then
    close(u)
    stop 1
  end if
  allocate(raw(fsize))
  read(u) raw
  close(u)

  call process_image(raw, fsize, out_w, out_h, out_bytes, min_byte, max_byte, mean_val, total_sum, ok)
  if (.not. ok) stop 1

  write(header_str, '(A, A, I0, 1X, I0, A, A, A)') 'P5', achar(10), out_w, out_h, achar(10), '255', achar(10)
  open(newunit=u, file=trim(output_path), access='stream', form='unformatted', status='replace', iostat=ios)
  if (ios /= 0) stop 1
  write(u) trim(header_str)
  write(u) out_bytes
  close(u)

  write(*, '(A, I0, A, I0, A, I0, A, I0, A, A, A, I0)') &
    'dimensions ', out_w, 'x', out_h, ' min ', min_byte, ' max ', max_byte, &
    ' mean ', trim(format_f4(mean_val)), ' sum ', total_sum

contains

  function format_f4(val) result(res)
    real(real64), intent(in) :: val
    character(len=64) :: res, tmp
    write(tmp, '(F0.4)') val
    tmp = adjustl(tmp)
    if (tmp(1:1) == '.') then
      res = '0' // trim(tmp)
    else if (tmp(1:2) == '-.') then
      res = '-0' // trim(tmp(2:))
    else
      res = trim(tmp)
    end if
  end function format_f4

end program image_processing

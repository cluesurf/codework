program word_frequency
  use, intrinsic :: iso_fortran_env, only: int64
  use code_module
  implicit none

  character(len=1024) :: file_path, arg
  integer :: argc, ios, u, top_n, limit, i
  integer(int64) :: fsize, total_words
  character(len=1), allocatable :: buf(:)

  argc = command_argument_count()
  if (argc < 1) then
    write(*, '(A)') 'Usage: program <file_path> [top_n]'
    stop 1
  end if

  call get_command_argument(1, file_path)
  top_n = 10
  if (argc >= 2) then
    call get_command_argument(2, arg)
    read(arg, *, iostat=ios) top_n
    if (ios /= 0) top_n = 10
  end if

  open(newunit=u, file=trim(file_path), access='stream', form='unformatted', status='old', iostat=ios)
  if (ios /= 0) then
    stop 1
  end if
  inquire(unit=u, size=fsize)

  if (fsize <= 0_int64) then
    close(u)
    write(*, '(A)') 'total 0 unique 0'
    stop
  end if

  allocate(buf(fsize))
  read(u) buf
  close(u)

  call count_words(buf, fsize, total_words)

  limit = min(top_n, entry_count)
  do i = 1, limit
    write(*, '(A, 1X, I0)') words(order(i))(1:word_lens(order(i))), counts(order(i))
  end do
  write(*, '(A, I0, A, I0)') 'total ', total_words, ' unique ', entry_count

end program word_frequency

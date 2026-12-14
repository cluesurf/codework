program concurrent_tasks
  use, intrinsic :: iso_fortran_env, only: int64
  use code_module
  implicit none

  character(len=512) :: base_url, jobs_path, arg, line
  character(len=128) :: job_id
  integer :: argc, ios, u, concurrency, i, s_pos, e_pos
  integer(int64) :: completed, failed, checksum, job_timeout
  logical :: ok

  argc = command_argument_count()
  if (argc < 2) then
    write(*, '(A)') 'Usage: program <base_url> <jobs_file> [concurrency]'
    stop 1
  end if

  call get_command_argument(1, base_url)
  call get_command_argument(2, jobs_path)
  concurrency = 4
  if (argc >= 3) then
    call get_command_argument(3, arg)
    read(arg, *, iostat=ios) concurrency
    if (ios /= 0 .or. concurrency < 1) concurrency = 1
  end if

  open(newunit=u, file=trim(jobs_path), status='old', action='read', iostat=ios)
  if (ios /= 0) stop 1
  job_count = 0
  do
    read(u, '(A)', iostat=ios) line
    if (ios /= 0) exit
    call trim_ascii_bounds(line, s_pos, e_pos)
    if (s_pos > e_pos) cycle
    if (line(s_pos:s_pos) == '#') cycle
    read(line(s_pos:e_pos), *, iostat=ios) job_id, job_timeout
    if (ios == 0) then
      call add_job(trim(job_id), job_timeout)
    end if
  end do
  close(u)

  call run_jobs(trim(base_url), concurrency, ok)
  if (.not. ok) stop 1

  completed = 0_int64
  failed = 0_int64
  checksum = 0_int64
  do i = 1, res_count
    if (results(i)%kind == OUT_OK) then
      completed = completed + 1_int64
      checksum = checksum + results(i)%detail
      write(*, '(A, A, I0)') trim(results(i)%id), ' ok ', results(i)%detail
    else if (results(i)%kind == OUT_HTTP_ERROR) then
      failed = failed + 1_int64
      write(*, '(A, A, I0)') trim(results(i)%id), ' http_error ', results(i)%detail
    else
      failed = failed + 1_int64
      write(*, '(A, A)') trim(results(i)%id), ' timeout'
    end if
  end do
  write(*, '(A, I0, A, I0, A, I0)') 'completed ', completed, ' failed ', failed, ' checksum ', checksum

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

end program concurrent_tasks

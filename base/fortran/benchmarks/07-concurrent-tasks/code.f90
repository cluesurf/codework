module code_module
  use, intrinsic :: iso_c_binding
  use, intrinsic :: iso_fortran_env, only: int64, real64
  implicit none

  integer(c_int), parameter :: AF_INET      = 2
  integer(c_int), parameter :: SOCK_STREAM  = 1
  integer(c_int), parameter :: F_GETFL      = 3
  integer(c_int), parameter :: F_SETFL      = 4
#ifdef __APPLE__
  integer(c_int), parameter :: O_NONBLOCK   = 4
  integer(c_int), parameter :: SOL_SOCKET   = 65535
  integer(c_int), parameter :: SO_ERROR     = 4103
  integer(c_int), parameter :: SO_NOSIGPIPE = 4130
  integer(c_int), parameter :: SEND_FLAGS   = 0
  integer(c_int), parameter :: EINTR        = 4
  integer(c_int), parameter :: EAGAIN       = 35
  integer(c_int), parameter :: EWOULDBLOCK  = 35
  integer(c_int), parameter :: EINPROGRESS  = 36
#else
  integer(c_int), parameter :: O_NONBLOCK   = 2048
  integer(c_int), parameter :: SOL_SOCKET   = 1
  integer(c_int), parameter :: SO_ERROR     = 4
  integer(c_int), parameter :: SO_NOSIGPIPE = 0
  integer(c_int), parameter :: SEND_FLAGS   = 16384
  integer(c_int), parameter :: EINTR        = 4
  integer(c_int), parameter :: EAGAIN       = 11
  integer(c_int), parameter :: EWOULDBLOCK  = 11
  integer(c_int), parameter :: EINPROGRESS  = 115
#endif
  integer(c_short), parameter :: POLLIN     = 1_c_short
  integer(c_short), parameter :: POLLOUT    = 4_c_short
  integer(c_short), parameter :: POLLERR    = 8_c_short
  integer(c_short), parameter :: POLLHUP    = 16_c_short

  integer, parameter :: ST_CONNECTING  = 0
  integer, parameter :: ST_WRITING     = 1
  integer, parameter :: ST_READING     = 2
  integer, parameter :: OUT_OK         = 1
  integer, parameter :: OUT_HTTP_ERROR = 2
  integer, parameter :: OUT_TIMEOUT    = 3

  integer, parameter :: REQ_CAP  = 1024
  integer, parameter :: RESP_CAP = 16384

  type, bind(c) :: sockaddr_in
#ifdef __APPLE__
    integer(c_int8_t) :: sin_len
    integer(c_int8_t) :: sin_family
#else
    integer(c_int16_t) :: sin_family
#endif
    integer(c_int8_t) :: sin_port_hi
    integer(c_int8_t) :: sin_port_lo
    integer(c_int32_t) :: sin_addr
    integer(c_int8_t) :: sin_zero(8)
  end type sockaddr_in

  type, bind(c) :: pollfd
    integer(c_int) :: fd
    integer(c_short) :: events
    integer(c_short) :: revents
  end type pollfd

  type :: job_t
    character(len=128) :: id = ''
    integer(int64) :: timeout_ms = 0
  end type job_t

  type :: result_t
    character(len=128) :: id = ''
    integer :: kind = OUT_TIMEOUT
    integer(int64) :: detail = 0
  end type result_t

  type :: active_t
    logical :: in_use = .false.
    integer(c_int) :: fd = -1
    integer :: job_idx = 0
    integer :: state = 0
    integer(int64) :: deadline_ms = 0
    character(len=REQ_CAP) :: req = ''
    integer :: req_len = 0
    integer :: req_sent = 0
    character(len=RESP_CAP) :: resp = ''
    integer :: resp_len = 0
  end type active_t

  interface
    function c_socket(domain, stype, proto) bind(c, name='socket') result(fd)
      import :: c_int
      integer(c_int), value :: domain, stype, proto
      integer(c_int) :: fd
    end function c_socket

    function c_connect(fd, addr, addrlen) bind(c, name='connect') result(rc)
      import :: c_int, c_ptr
      integer(c_int), value :: fd
      type(c_ptr), value :: addr
      integer(c_int), value :: addrlen
      integer(c_int) :: rc
    end function c_connect

    function c_close(fd) bind(c, name='close') result(rc)
      import :: c_int
      integer(c_int), value :: fd
      integer(c_int) :: rc
    end function c_close

    function c_fcntl(fd, cmd, arg) bind(c, name='fcntl') result(rc)
      import :: c_int
      integer(c_int), value :: fd, cmd, arg
      integer(c_int) :: rc
    end function c_fcntl

    function c_getsockopt(fd, level, optname, optval, optlen) bind(c, name='getsockopt') result(rc)
      import :: c_int, c_ptr
      integer(c_int), value :: fd, level, optname
      type(c_ptr), value :: optval, optlen
      integer(c_int) :: rc
    end function c_getsockopt

    function c_setsockopt(fd, level, optname, optval, optlen) bind(c, name='setsockopt') result(rc)
      import :: c_int, c_ptr
      integer(c_int), value :: fd, level, optname
      type(c_ptr), value :: optval
      integer(c_int), value :: optlen
      integer(c_int) :: rc
    end function c_setsockopt

#ifdef __APPLE__
    function c_errno_ptr() bind(c, name='__error') result(ptr)
#else
    function c_errno_ptr() bind(c, name='__errno_location') result(ptr)
#endif
      import :: c_ptr
      type(c_ptr) :: ptr
    end function c_errno_ptr

    function c_send(fd, buf, n, flags) bind(c, name='send') result(rc)
      import :: c_int, c_ptr, c_size_t
      integer(c_int), value :: fd, flags
      type(c_ptr), value :: buf
      integer(c_size_t), value :: n
      integer(c_size_t) :: rc
    end function c_send

    function c_recv(fd, buf, n, flags) bind(c, name='recv') result(rc)
      import :: c_int, c_ptr, c_size_t
      integer(c_int), value :: fd, flags
      type(c_ptr), value :: buf
      integer(c_size_t), value :: n
      integer(c_size_t) :: rc
    end function c_recv

    function c_poll(fds, nfds, timeout) bind(c, name='poll') result(rc)
      import :: c_int, c_ptr
      type(c_ptr), value :: fds
      integer(c_int), value :: nfds, timeout
      integer(c_int) :: rc
    end function c_poll

    function c_inet_pton(af, src, dst) bind(c, name='inet_pton') result(rc)
      import :: c_int, c_ptr, c_char
      integer(c_int), value :: af
      character(kind=c_char), intent(in) :: src(*)
      type(c_ptr), value :: dst
      integer(c_int) :: rc
    end function c_inet_pton
  end interface

  character(len=128) :: host_header = ''
  integer :: concurrency_limit = 4
  integer :: job_count = 0
  integer :: job_cap = 0
  integer :: next_job = 1
  integer :: res_count = 0
  integer :: active_count = 0
  type(sockaddr_in), target :: server_addr
  type(job_t), allocatable :: jobs(:)
  type(result_t), allocatable :: results(:)
  type(active_t), allocatable :: slots(:)
  character(len=1), target :: io_buf(4096)

contains

  integer(c_int) function get_errno()
    type(c_ptr) :: ptr
    integer(c_int), pointer :: val
    ptr = c_errno_ptr()
    call c_f_pointer(ptr, val)
    get_errno = val
  end function get_errno

  subroutine add_job(in_id, in_timeout_ms)
    character(len=*), intent(in) :: in_id
    integer(int64), intent(in) :: in_timeout_ms
    integer :: new_cap
    type(job_t), allocatable :: next_jobs(:)

    if (.not. allocated(jobs)) then
      job_cap = 256
      allocate(jobs(job_cap))
    else if (job_count >= job_cap) then
      new_cap = job_cap * 2
      allocate(next_jobs(new_cap))
      next_jobs(1:job_count) = jobs(1:job_count)
      call move_alloc(next_jobs, jobs)
      job_cap = new_cap
    end if

    job_count = job_count + 1
    jobs(job_count)%id = in_id
    jobs(job_count)%timeout_ms = in_timeout_ms
  end subroutine add_job

  subroutine run_jobs(base_url, in_concurrency, ok)
    character(len=*), intent(in) :: base_url
    integer, intent(in) :: in_concurrency
    logical, intent(out) :: ok

    character(len=128) :: host
    integer :: port, k, n_poll, prc, wait_ms, s_idx, i
    integer(c_int), target :: so_err, so_len
    integer(c_int) :: gsrc
    integer(int64) :: now_t, rem_t, min_rem
    type(pollfd), allocatable, target :: pfds(:)
    integer, allocatable :: pfd_to_slot(:)

    ok = .false.
    if (job_count <= 0) then
      res_count = 0
      ok = .true.
      return
    end if

    concurrency_limit = max(1, min(in_concurrency, job_count))

    call parse_base_url(trim(base_url), host, port, host_header)
    if (trim(host) == 'localhost') host = '127.0.0.1'

#ifdef __APPLE__
    server_addr%sin_len = 16_c_int8_t
    server_addr%sin_family = int(AF_INET, c_int8_t)
#else
    server_addr%sin_family = int(AF_INET, c_int16_t)
#endif
    server_addr%sin_port_hi = to_i8(port / 256)
    server_addr%sin_port_lo = to_i8(mod(port, 256))
    server_addr%sin_addr = 0_c_int32_t
    server_addr%sin_zero = 0_c_int8_t
    if (c_inet_pton(AF_INET, trim(host) // c_null_char, c_loc(server_addr%sin_addr)) /= 1) then
      return
    end if

    if (allocated(results)) deallocate(results)
    if (allocated(slots)) deallocate(slots)
    allocate(results(job_count))
    allocate(slots(concurrency_limit))
    allocate(pfds(concurrency_limit))
    allocate(pfd_to_slot(concurrency_limit))

    next_job = 1
    res_count = 0
    active_count = 0
    do k = 1, concurrency_limit
      slots(k)%in_use = .false.
      slots(k)%fd = -1
    end do

    call launch_pending()

    do while (active_count > 0)
      now_t = now_ms()
      min_rem = 50_int64
      do k = 1, concurrency_limit
        if (.not. slots(k)%in_use) cycle
        rem_t = slots(k)%deadline_ms - now_t
        if (rem_t <= 0_int64) then
          call finish_slot(k, OUT_TIMEOUT, 0_int64)
        else if (rem_t < min_rem) then
          min_rem = rem_t
        end if
      end do

      call launch_pending()
      if (active_count == 0) exit

      n_poll = 0
      do k = 1, concurrency_limit
        if (.not. slots(k)%in_use) cycle
        n_poll = n_poll + 1
        pfds(n_poll)%fd = slots(k)%fd
        if (slots(k)%state == ST_CONNECTING .or. slots(k)%state == ST_WRITING) then
          pfds(n_poll)%events = POLLOUT
        else
          pfds(n_poll)%events = POLLIN
        end if
        pfds(n_poll)%revents = 0_c_short
        pfd_to_slot(n_poll) = k
      end do

      wait_ms = int(max(1_int64, min(min_rem, 50_int64)))
      prc = c_poll(c_loc(pfds(1)), int(n_poll, c_int), int(wait_ms, c_int))

      if (prc > 0) then
        do i = 1, n_poll
          if (pfds(i)%revents == 0_c_short) cycle
          s_idx = pfd_to_slot(i)
          if (.not. slots(s_idx)%in_use) cycle

          if (slots(s_idx)%state == ST_CONNECTING) then
            so_err = 0_c_int
            so_len = 4_c_int
            gsrc = c_getsockopt(slots(s_idx)%fd, SOL_SOCKET, SO_ERROR, c_loc(so_err), c_loc(so_len))
            if (gsrc /= 0_c_int .or. so_err /= 0_c_int .or. &
                iand(pfds(i)%revents, POLLERR) /= 0_c_short) then
              call finish_slot(s_idx, OUT_TIMEOUT, 0_int64)
            else if (iand(pfds(i)%revents, POLLOUT) /= 0_c_short .or. &
                     iand(pfds(i)%revents, POLLHUP) /= 0_c_short) then
              slots(s_idx)%state = ST_WRITING
              call handle_write(s_idx)
            end if
            cycle
          end if

          if (iand(pfds(i)%revents, POLLERR) /= 0_c_short) then
            call finish_slot(s_idx, OUT_TIMEOUT, 0_int64)
            cycle
          end if

          if (slots(s_idx)%state == ST_WRITING) then
            if (iand(pfds(i)%revents, POLLOUT) /= 0_c_short) then
              call handle_write(s_idx)
            else if (iand(pfds(i)%revents, POLLHUP) /= 0_c_short) then
              call finish_slot(s_idx, OUT_TIMEOUT, 0_int64)
            end if
          else if (slots(s_idx)%state == ST_READING .and. &
                   (iand(pfds(i)%revents, POLLIN) /= 0_c_short .or. &
                    iand(pfds(i)%revents, POLLHUP) /= 0_c_short)) then
            call handle_read(s_idx)
          end if
        end do
      end if

      call launch_pending()
    end do

    if (res_count > 1) then
      call sort_results(res_count)
    end if
    ok = .true.
  end subroutine run_jobs

  integer(c_int8_t) function to_i8(v)
    integer, intent(in) :: v
    if (v > 127) then
      to_i8 = int(v - 256, c_int8_t)
    else
      to_i8 = int(v, c_int8_t)
    end if
  end function to_i8

  integer(int64) function now_ms()
    integer(int64) :: cnt, rate
    call system_clock(cnt, rate)
    now_ms = int(real(cnt, real64) * 1000.0_real64 / real(rate, real64), int64)
  end function now_ms

  subroutine parse_base_url(url, out_host, out_port, out_hh)
    character(len=*), intent(in) :: url
    character(len=*), intent(out) :: out_host, out_hh
    integer, intent(out) :: out_port
    character(len=256) :: work
    integer :: slash_pos, colon_pos, ios_p

    work = url
    if (len_trim(work) >= 7) then
      if (work(1:7) == 'http://') work = work(8:)
    end if
    slash_pos = index(work, '/')
    if (slash_pos > 0) work = work(1:slash_pos - 1)
    colon_pos = index(work, ':')
    if (colon_pos > 0) then
      out_host = work(1:colon_pos - 1)
      read(work(colon_pos + 1:), *, iostat=ios_p) out_port
      if (ios_p /= 0) out_port = 80
      out_hh = trim(work)
    else
      out_host = trim(work)
      out_port = 80
      out_hh = trim(out_host) // ':80'
    end if
  end subroutine parse_base_url

  subroutine launch_pending()
    integer :: s, k, init_state
    integer(c_int) :: fd, fl, rc, err_no
    integer(c_int), target :: opt_one
    character(len=512) :: req_str
    character(len=2), parameter :: CRLF = achar(13) // achar(10)

    opt_one = 1_c_int
    do while (active_count < concurrency_limit .and. next_job <= job_count)
      s = 0
      do k = 1, concurrency_limit
        if (.not. slots(k)%in_use) then
          s = k
          exit
        end if
      end do
      if (s == 0) exit

      fd = c_socket(AF_INET, SOCK_STREAM, 0_c_int)
      if (fd < 0_c_int) then
        res_count = res_count + 1
        results(res_count)%id = jobs(next_job)%id
        results(res_count)%kind = OUT_TIMEOUT
        results(res_count)%detail = 0_int64
        next_job = next_job + 1
        cycle
      end if

#ifdef __APPLE__
      rc = c_setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, c_loc(opt_one), 4_c_int)
#endif
      fl = c_fcntl(fd, F_GETFL, 0_c_int)
      rc = c_fcntl(fd, F_SETFL, ior(fl, O_NONBLOCK))
      rc = c_connect(fd, c_loc(server_addr), 16_c_int)
      if (rc == 0_c_int) then
        init_state = ST_WRITING
      else
        err_no = get_errno()
        if (err_no == EINPROGRESS) then
          init_state = ST_CONNECTING
        else
          rc = c_close(fd)
          res_count = res_count + 1
          results(res_count)%id = jobs(next_job)%id
          results(res_count)%kind = OUT_TIMEOUT
          results(res_count)%detail = 0_int64
          next_job = next_job + 1
          cycle
        end if
      end if

      req_str = 'GET /job/' // trim(jobs(next_job)%id) // ' HTTP/1.1' // CRLF // &
                'Host: ' // trim(host_header) // CRLF // &
                'Connection: close' // CRLF // CRLF

      slots(s)%in_use = .true.
      slots(s)%fd = fd
      slots(s)%job_idx = next_job
      slots(s)%state = init_state
      slots(s)%deadline_ms = now_ms() + jobs(next_job)%timeout_ms
      slots(s)%req = req_str
      slots(s)%req_len = len_trim(req_str)
      slots(s)%req_sent = 0
      slots(s)%resp = ''
      slots(s)%resp_len = 0

      active_count = active_count + 1
      next_job = next_job + 1
    end do
  end subroutine launch_pending

  subroutine finish_slot(s, kind, detail)
    integer, intent(in) :: s, kind
    integer(int64), intent(in) :: detail
    integer :: rc
    if (.not. slots(s)%in_use) return
    rc = c_close(slots(s)%fd)
    res_count = res_count + 1
    results(res_count)%id = jobs(slots(s)%job_idx)%id
    results(res_count)%kind = kind
    results(res_count)%detail = detail
    slots(s)%in_use = .false.
    slots(s)%fd = -1
    active_count = active_count - 1
  end subroutine finish_slot

  subroutine handle_write(s)
    integer, intent(in) :: s
    integer :: rem, j
    integer(c_int) :: err_no
    integer(c_size_t) :: sent

    rem = slots(s)%req_len - slots(s)%req_sent
    if (rem <= 0) then
      slots(s)%state = ST_READING
      return
    end if
    do j = 1, rem
      io_buf(j) = slots(s)%req(slots(s)%req_sent + j : slots(s)%req_sent + j)
    end do
    sent = c_send(slots(s)%fd, c_loc(io_buf(1)), int(rem, c_size_t), SEND_FLAGS)
    if (sent > 0) then
      slots(s)%req_sent = slots(s)%req_sent + int(sent)
      if (slots(s)%req_sent >= slots(s)%req_len) then
        slots(s)%state = ST_READING
      end if
    else if (sent < 0) then
      err_no = get_errno()
      if (err_no == EAGAIN .or. err_no == EWOULDBLOCK .or. err_no == EINTR) return
      call finish_slot(s, OUT_TIMEOUT, 0_int64)
    end if
  end subroutine handle_write

  subroutine handle_read(s)
    integer, intent(in) :: s
    integer(c_size_t) :: nread
    integer(c_int) :: err_no
    integer :: j, space_left, to_copy, out_kind
    integer(int64) :: out_detail

    nread = c_recv(slots(s)%fd, c_loc(io_buf(1)), 4096_c_size_t, 0_c_int)
    if (nread > 0) then
      space_left = RESP_CAP - slots(s)%resp_len
      to_copy = min(int(nread), space_left)
      do j = 1, to_copy
        slots(s)%resp(slots(s)%resp_len + j : slots(s)%resp_len + j) = io_buf(j)
      end do
      slots(s)%resp_len = slots(s)%resp_len + to_copy
    else if (nread == 0) then
      call parse_http(slots(s)%resp(1:slots(s)%resp_len), out_kind, out_detail)
      call finish_slot(s, out_kind, out_detail)
    else
      err_no = get_errno()
      if (err_no == EAGAIN .or. err_no == EWOULDBLOCK .or. err_no == EINTR) return
      call finish_slot(s, OUT_TIMEOUT, 0_int64)
    end if
  end subroutine handle_read

  subroutine parse_http(resp, kind, detail)
    character(len=*), intent(in) :: resp
    integer, intent(out) :: kind
    integer(int64), intent(out) :: detail
    character(len=4), parameter :: SEP4 = achar(13) // achar(10) // achar(13) // achar(10)
    character(len=2), parameter :: SEP2 = achar(10) // achar(10)
    character(len=2), parameter :: CRLF = achar(13) // achar(10)
    integer :: sep_pos, body_start, sp1, sp2, ios_p, st_code, b_start, b_end, c
    integer :: pos, crlf_pos, chunk_sz, dec_len, d_digit, k_idx
    character(len=64) :: status_str, body_trim
    character(len=RESP_CAP) :: hdr_lower, decoded
    logical :: is_chunked
    integer(int64) :: val

    kind = OUT_TIMEOUT
    detail = 0_int64

    sep_pos = index(resp, SEP4)
    if (sep_pos > 0) then
      body_start = sep_pos + 4
    else
      sep_pos = index(resp, SEP2)
      if (sep_pos <= 0) return
      body_start = sep_pos + 2
    end if

    sp1 = index(resp(1:sep_pos), ' ')
    if (sp1 <= 0) return
    do while (sp1 < sep_pos .and. resp(sp1:sp1) == ' ')
      sp1 = sp1 + 1
    end do
    sp2 = sp1
    do while (sp2 <= sep_pos)
      c = iachar(resp(sp2:sp2))
      if (c < 48 .or. c > 57) exit
      sp2 = sp2 + 1
    end do
    if (sp2 <= sp1) return
    status_str = resp(sp1:sp2 - 1)
    read(status_str, *, iostat=ios_p) st_code
    if (ios_p /= 0 .or. st_code <= 0) return

    if (st_code /= 200) then
      kind = OUT_HTTP_ERROR
      detail = int(st_code, int64)
      return
    end if

    hdr_lower = ''
    do k_idx = 1, min(sep_pos, RESP_CAP)
      c = iachar(resp(k_idx:k_idx))
      if (c >= 65 .and. c <= 90) c = c + 32
      hdr_lower(k_idx:k_idx) = achar(c)
    end do
    is_chunked = (index(hdr_lower(1:sep_pos), 'transfer-encoding:') > 0 .and. &
                  index(hdr_lower(1:sep_pos), 'chunked') > 0)

    if (is_chunked) then
      decoded = ''
      dec_len = 0
      pos = body_start
      do while (pos <= len(resp))
        crlf_pos = index(resp(pos:), CRLF)
        if (crlf_pos <= 0) return
        crlf_pos = pos + crlf_pos - 1
        chunk_sz = 0
        do k_idx = pos, crlf_pos - 1
          c = iachar(resp(k_idx:k_idx))
          if (c == 59) exit
          if (c >= 48 .and. c <= 57) then
            d_digit = c - 48
          else if (c >= 65 .and. c <= 70) then
            d_digit = c - 55
          else if (c >= 97 .and. c <= 102) then
            d_digit = c - 87
          else
            cycle
          end if
          chunk_sz = chunk_sz * 16 + d_digit
        end do
        pos = crlf_pos + 2
        if (chunk_sz == 0) exit
        if (pos + chunk_sz - 1 > len(resp)) return
        decoded(dec_len + 1 : dec_len + chunk_sz) = resp(pos : pos + chunk_sz - 1)
        dec_len = dec_len + chunk_sz
        pos = pos + chunk_sz
        if (pos + 1 <= len(resp)) then
          if (resp(pos:pos + 1) == CRLF) pos = pos + 2
        end if
      end do
      b_start = 1
      b_end = dec_len
      do while (b_start <= b_end)
        c = iachar(decoded(b_start:b_start))
        if (c /= 32 .and. c /= 9 .and. c /= 10 .and. c /= 13) exit
        b_start = b_start + 1
      end do
      do while (b_end >= b_start)
        c = iachar(decoded(b_end:b_end))
        if (c /= 32 .and. c /= 9 .and. c /= 10 .and. c /= 13) exit
        b_end = b_end - 1
      end do
      if (b_end < b_start) return
      body_trim = decoded(b_start:b_end)
    else
      b_start = body_start
      b_end = len(resp)
      do while (b_start <= b_end)
        c = iachar(resp(b_start:b_start))
        if (c /= 32 .and. c /= 9 .and. c /= 10 .and. c /= 13) exit
        b_start = b_start + 1
      end do
      do while (b_end >= b_start)
        c = iachar(resp(b_end:b_end))
        if (c /= 32 .and. c /= 9 .and. c /= 10 .and. c /= 13) exit
        b_end = b_end - 1
      end do
      if (b_end < b_start) return
      body_trim = resp(b_start:b_end)
    end if

    read(body_trim, *, iostat=ios_p) val
    if (ios_p == 0) then
      kind = OUT_OK
      detail = val
    end if
  end subroutine parse_http

  subroutine sort_results(n)
    integer, intent(in) :: n
    integer :: ii, jj
    type(result_t) :: tmp
    do ii = 1, n - 1
      do jj = ii + 1, n
        if (trim(results(jj)%id) < trim(results(ii)%id)) then
          tmp = results(ii)
          results(ii) = results(jj)
          results(jj) = tmp
        end if
      end do
    end do
  end subroutine sort_results

end module code_module

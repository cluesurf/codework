program word_frequency
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none

  integer, parameter :: MAX_WLEN = 128
  character(len=1024) :: file_path, arg
  integer :: argc, ios, u, top_n, limit, i, b, wlen
  integer(int64) :: fsize, pos, total_words
  character(len=1), allocatable :: buf(:)
  character(len=MAX_WLEN) :: cur_word

  integer :: table_cap, entry_count, entry_cap
  integer, allocatable :: slots(:)
  character(len=MAX_WLEN), allocatable :: words(:)
  integer, allocatable :: word_lens(:)
  integer(int64), allocatable :: counts(:)
  integer, allocatable :: order(:)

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

  table_cap = 1024
  entry_cap = 512
  entry_count = 0
  allocate(slots(0:table_cap - 1))
  slots = 0
  allocate(words(entry_cap), word_lens(entry_cap), counts(entry_cap))

  total_words = 0_int64
  wlen = 0
  cur_word = ' '

  do pos = 1_int64, fsize
    b = iachar(buf(pos))
    if ((b >= 65 .and. b <= 90) .or. (b >= 97 .and. b <= 122)) then
      if (b <= 90) b = b + 32
      if (wlen < MAX_WLEN) then
        wlen = wlen + 1
        cur_word(wlen:wlen) = achar(b)
      end if
    else
      if (wlen > 0) then
        call insert_word(cur_word(1:wlen), wlen)
        total_words = total_words + 1_int64
        wlen = 0
      end if
    end if
  end do
  if (wlen > 0) then
    call insert_word(cur_word(1:wlen), wlen)
    total_words = total_words + 1_int64
  end if

  allocate(order(entry_count))
  do i = 1, entry_count
    order(i) = i
  end do

  if (entry_count > 1) then
    call quicksort(order, 1, entry_count)
  end if

  limit = min(top_n, entry_count)
  do i = 1, limit
    write(*, '(A, 1X, I0)') words(order(i))(1:word_lens(order(i))), counts(order(i))
  end do
  write(*, '(A, I0, A, I0)') 'total ', total_words, ' unique ', entry_count

contains

  function hash_word(w, wl) result(h)
    character(len=*), intent(in) :: w
    integer, intent(in) :: wl
    integer(int64) :: h
    integer :: k
    h = 2166136261_int64
    do k = 1, wl
      h = ieor(h, int(iachar(w(k:k)), int64))
      h = mod(h * 16777619_int64, 4294967296_int64)
    end do
  end function hash_word

  subroutine rehash()
    integer :: new_cap, k, slot, mask
    integer(int64) :: h
    integer, allocatable :: new_slots(:)

    new_cap = table_cap * 2
    allocate(new_slots(0:new_cap - 1))
    new_slots = 0
    mask = new_cap - 1

    do k = 1, entry_count
      h = hash_word(words(k), word_lens(k))
      slot = int(iand(h, int(mask, int64)))
      do while (new_slots(slot) /= 0)
        slot = iand(slot + 1, mask)
      end do
      new_slots(slot) = k
    end do

    call move_alloc(new_slots, slots)
    table_cap = new_cap
  end subroutine rehash

  subroutine grow_entries()
    integer :: new_cap
    character(len=MAX_WLEN), allocatable :: new_words(:)
    integer, allocatable :: new_lens(:)
    integer(int64), allocatable :: new_counts(:)

    new_cap = entry_cap * 2
    allocate(new_words(new_cap), new_lens(new_cap), new_counts(new_cap))
    new_words(1:entry_count) = words(1:entry_count)
    new_lens(1:entry_count) = word_lens(1:entry_count)
    new_counts(1:entry_count) = counts(1:entry_count)
    call move_alloc(new_words, words)
    call move_alloc(new_lens, word_lens)
    call move_alloc(new_counts, counts)
    entry_cap = new_cap
  end subroutine grow_entries

  subroutine insert_word(w, wl)
    character(len=*), intent(in) :: w
    integer, intent(in) :: wl
    integer(int64) :: h
    integer :: slot, mask, idx

    if ((entry_count + 1) * 2 >= table_cap) then
      call rehash()
    end if

    mask = table_cap - 1
    h = hash_word(w, wl)
    slot = int(iand(h, int(mask, int64)))
    do
      idx = slots(slot)
      if (idx == 0) then
        if (entry_count == entry_cap) call grow_entries()
        entry_count = entry_count + 1
        words(entry_count) = ' '
        words(entry_count)(1:wl) = w(1:wl)
        word_lens(entry_count) = wl
        counts(entry_count) = 1_int64
        slots(slot) = entry_count
        return
      end if
      if (word_lens(idx) == wl) then
        if (words(idx)(1:wl) == w(1:wl)) then
          counts(idx) = counts(idx) + 1_int64
          return
        end if
      end if
      slot = iand(slot + 1, mask)
    end do
  end subroutine insert_word

  logical function comes_before(a, b)
    integer, intent(in) :: a, b
    if (counts(a) /= counts(b)) then
      comes_before = counts(a) > counts(b)
    else
      comes_before = words(a)(1:word_lens(a)) < words(b)(1:word_lens(b))
    end if
  end function comes_before

  recursive subroutine quicksort(arr, lo, hi)
    integer, intent(inout) :: arr(:)
    integer, intent(in) :: lo, hi
    integer :: i, j, pivot, tmp

    if (lo >= hi) return
    pivot = arr((lo + hi) / 2)
    i = lo
    j = hi
    do
      do while (comes_before(arr(i), pivot))
        i = i + 1
      end do
      do while (comes_before(pivot, arr(j)))
        j = j - 1
      end do
      if (i <= j) then
        tmp = arr(i)
        arr(i) = arr(j)
        arr(j) = tmp
        i = i + 1
        j = j - 1
      end if
      if (i > j) exit
    end do
    if (lo < j) call quicksort(arr, lo, j)
    if (i < hi) call quicksort(arr, i, hi)
  end subroutine quicksort

end program word_frequency

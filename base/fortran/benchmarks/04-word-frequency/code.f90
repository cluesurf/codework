module code_module
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none

  integer :: table_cap = 0
  integer :: entry_count = 0
  integer :: entry_cap = 0
  integer :: arena_cap = 0
  integer :: arena_len = 0
  integer, allocatable :: slots(:)
  character(len=:), allocatable :: arena
  integer, allocatable :: word_starts(:)
  integer, allocatable :: word_lens(:)
  integer(int64), allocatable :: counts(:)
  integer, allocatable :: order(:)

contains

  subroutine count_words(buf, fsize, total_words)
    character(len=1), intent(in) :: buf(:)
    integer(int64), intent(in) :: fsize
    integer(int64), intent(out) :: total_words
    character(len=:), allocatable :: cur_word, next_word
    integer :: i, b, wlen, cur_cap, next_cap
    integer(int64) :: pos

    table_cap = 1024
    entry_cap = 512
    entry_count = 0
    arena_cap = 16384
    arena_len = 0
    if (allocated(slots)) deallocate(slots)
    if (allocated(arena)) deallocate(arena)
    if (allocated(word_starts)) deallocate(word_starts)
    if (allocated(word_lens)) deallocate(word_lens)
    if (allocated(counts)) deallocate(counts)
    if (allocated(order)) deallocate(order)

    allocate(slots(0:table_cap - 1))
    slots = 0
    allocate(character(len=arena_cap) :: arena)
    allocate(word_starts(entry_cap), word_lens(entry_cap), counts(entry_cap))

    cur_cap = 256
    allocate(character(len=cur_cap) :: cur_word)

    total_words = 0_int64
    wlen = 0

    do pos = 1_int64, fsize
      b = iachar(buf(pos))
      if ((b >= 65 .and. b <= 90) .or. (b >= 97 .and. b <= 122)) then
        if (b <= 90) b = b + 32
        if (wlen == cur_cap) then
          next_cap = cur_cap * 2
          allocate(character(len=next_cap) :: next_word)
          next_word(1:wlen) = cur_word(1:wlen)
          call move_alloc(next_word, cur_word)
          cur_cap = next_cap
        end if
        wlen = wlen + 1
        cur_word(wlen:wlen) = achar(b)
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
  end subroutine count_words

  function word_text(idx) result(res)
    integer, intent(in) :: idx
    character(len=:), allocatable :: res
    integer :: s, wl
    s = word_starts(idx)
    wl = word_lens(idx)
    res = arena(s : s + wl - 1)
  end function word_text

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

  subroutine grow_arena(needed)
    integer, intent(in) :: needed
    integer :: new_cap
    character(len=:), allocatable :: new_arena

    new_cap = max(arena_cap * 2, needed)
    allocate(character(len=new_cap) :: new_arena)
    if (arena_len > 0) then
      new_arena(1:arena_len) = arena(1:arena_len)
    end if
    call move_alloc(new_arena, arena)
    arena_cap = new_cap
  end subroutine grow_arena

  subroutine rehash()
    integer :: new_cap, k, slot, mask, s, wl
    integer(int64) :: h
    integer, allocatable :: new_slots(:)

    new_cap = table_cap * 2
    allocate(new_slots(0:new_cap - 1))
    new_slots = 0
    mask = new_cap - 1

    do k = 1, entry_count
      s = word_starts(k)
      wl = word_lens(k)
      h = hash_word(arena(s : s + wl - 1), wl)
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
    integer, allocatable :: new_starts(:)
    integer, allocatable :: new_lens(:)
    integer(int64), allocatable :: new_counts(:)

    new_cap = entry_cap * 2
    allocate(new_starts(new_cap), new_lens(new_cap), new_counts(new_cap))
    new_starts(1:entry_count) = word_starts(1:entry_count)
    new_lens(1:entry_count) = word_lens(1:entry_count)
    new_counts(1:entry_count) = counts(1:entry_count)
    call move_alloc(new_starts, word_starts)
    call move_alloc(new_lens, word_lens)
    call move_alloc(new_counts, counts)
    entry_cap = new_cap
  end subroutine grow_entries

  subroutine insert_word(w, wl)
    character(len=*), intent(in) :: w
    integer, intent(in) :: wl
    integer(int64) :: h
    integer :: slot, mask, idx, s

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
        if (arena_len + wl > arena_cap) call grow_arena(arena_len + wl)
        entry_count = entry_count + 1
        word_starts(entry_count) = arena_len + 1
        word_lens(entry_count) = wl
        arena(arena_len + 1 : arena_len + wl) = w(1:wl)
        arena_len = arena_len + wl
        counts(entry_count) = 1_int64
        slots(slot) = entry_count
        return
      end if
      if (word_lens(idx) == wl) then
        s = word_starts(idx)
        if (arena(s : s + wl - 1) == w(1:wl)) then
          counts(idx) = counts(idx) + 1_int64
          return
        end if
      end if
      slot = iand(slot + 1, mask)
    end do
  end subroutine insert_word

  logical function comes_before(a, b)
    integer, intent(in) :: a, b
    integer :: sa, sb
    if (counts(a) /= counts(b)) then
      comes_before = counts(a) > counts(b)
    else
      sa = word_starts(a)
      sb = word_starts(b)
      comes_before = arena(sa : sa + word_lens(a) - 1) < arena(sb : sb + word_lens(b) - 1)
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

end module code_module

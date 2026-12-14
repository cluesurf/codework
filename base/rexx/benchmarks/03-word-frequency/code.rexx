/* ASCII word frequency counter using ooREXX .table and mergesort */
::routine entry_less
  use strict arg a, b
  if a[2] \= b[2] then return a[2] > b[2]
  return a[1] << b[1]

::routine merge_sort
  use strict arg arr, scratch, lo, hi
  if lo >= hi then return
  mid = (lo + hi) % 2
  call merge_sort arr, scratch, lo, mid
  call merge_sort arr, scratch, mid + 1, hi
  l = lo
  r = mid + 1
  d = lo
  do while l <= mid & r <= hi
    if entry_less(arr[l], arr[r]) then do
      scratch[d] = arr[l]
      l = l + 1
    end
    else do
      scratch[d] = arr[r]
      r = r + 1
    end
    d = d + 1
  end
  do while l <= mid
    scratch[d] = arr[l]
    l = l + 1
    d = d + 1
  end
  do while r <= hi
    scratch[d] = arr[r]
    r = r + 1
    d = d + 1
  end
  do i = lo to hi
    arr[i] = scratch[i]
  end
  return

::routine count_words public
  signal on novalue
  use strict arg content

  letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
  upper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
  lower = "abcdefghijklmnopqrstuvwxyz"

  tbl = .table~new
  total = 0
  pos = 1
  clen = length(content)

  do while pos <= clen
    start_pos = verify(content, letters, "Match", pos)
    if start_pos == 0 then leave
    end_pos = verify(content, letters, "Nomatch", start_pos)
    if end_pos == 0 then do
      w = translate(substr(content, start_pos), lower, upper)
      pos = clen + 1
    end
    else do
      w = translate(substr(content, start_pos, end_pos - start_pos), lower, upper)
      pos = end_pos + 1
    end
    total = total + 1
    prev = tbl[w]
    if prev == .nil then tbl[w] = 1
    else tbl[w] = prev + 1
  end

  unique = tbl~items
  entries = .array~new(unique)
  idx = 1
  supplier = tbl~supplier
  do while supplier~available
    entries[idx] = .array~of(supplier~index, supplier~item)
    idx = idx + 1
    supplier~next
  end

  if unique > 1 then do
    scratch = .array~new(unique)
    call merge_sort entries, scratch, 1, unique
  end

  return .array~of(entries, total, unique)

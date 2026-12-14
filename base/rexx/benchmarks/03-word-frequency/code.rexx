/* ASCII word frequency counter in Classic/Regina REXX using stems and bottom-up mergesort */
signal on novalue
numeric digits 18
parse arg content, top_n

letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
upper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
lower = "abcdefghijklmnopqrstuvwxyz"

counts. = 0
unique = 0
total = 0
pos = 1
clen = length(content)

do while pos <= clen
  start_pos = verify(content, letters, "M", pos)
  if start_pos == 0 then leave
  end_pos = verify(content, letters, "N", start_pos)
  if end_pos == 0 then do
    w = translate(substr(content, start_pos), lower, upper)
    pos = clen + 1
  end
  else do
    w = translate(substr(content, start_pos, end_pos - start_pos), lower, upper)
    pos = end_pos + 1
  end
  total = total + 1
  if counts.w = 0 then do
    unique = unique + 1
    words.unique = w
    counts.w = 1
  end
  else counts.w = counts.w + 1
end

width = 1
do while width < unique
  lo = 1
  do while lo <= unique
    mid = lo + width - 1
    if mid >= unique then leave
    hi = lo + 2 * width - 1
    if hi > unique then hi = unique
    l = lo
    r = mid + 1
    d = lo
    do while l <= mid & r <= hi
      wl = words.l
      wr = words.r
      cl = counts.wl
      cr = counts.wr
      if cl > cr | (cl = cr & wl << wr) then do
        scratch.d = wl
        l = l + 1
      end
      else do
        scratch.d = wr
        r = r + 1
      end
      d = d + 1
    end
    do while l <= mid
      scratch.d = words.l
      l = l + 1
      d = d + 1
    end
    do while r <= hi
      scratch.d = words.r
      r = r + 1
      d = d + 1
    end
    do idx = lo to hi
      words.idx = scratch.idx
    end
    lo = lo + 2 * width
  end
  width = width * 2
end

lf = d2c(10)
lim = min(top_n, unique)
out = ""
do k = 1 to lim
  wk = words.k
  out = out || wk counts.wk || lf
end
out = out || "total" total "unique" unique
return out

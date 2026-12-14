count_words =: 4 : 0
  raw =. x
  top_n =. y
  bytes =. a. i. raw
  upper =. (bytes >: 65) *. (bytes <: 90)
  bytes =. bytes + 32 * upper
  alpha =. (bytes >: 97) *. (bytes <: 122)
  if. 0 = +/ alpha do.
    , < 'total 0 unique 0' return.
  end.
  chars =. bytes { a.
  padded =. 0 , alpha , 0
  s_idx =. I. (}. padded) > }: padded
  e_idx =. I. (}. padded) < }: padded
  total_words =. # s_idx
  words =. 0 $ a:
  i =. 0
  while. i < total_words do.
    words =. words , < (s_idx {~ i) (}.~ [) (e_idx {~ i) {. chars
    i =. i + 1
  end.
  sorted_words =. /:~ words
  uniq =. ~. sorted_words
  counts =. #/.~ sorted_words
  ord =. \: counts
  uniq =. ord { uniq
  counts =. ord { counts
  limit =. (0 >. top_n) <. # uniq
  lines =. 0 $ a:
  i =. 0
  while. i < limit do.
    lines =. lines , < (> i { uniq) , ' ' , (": i { counts)
    i =. i + 1
  end.
  lines , < 'total ' , (": total_words) , ' unique ' , (": # uniq)
)

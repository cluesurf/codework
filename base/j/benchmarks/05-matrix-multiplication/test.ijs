script_path =: > 1 { ARGV
script_dir =: ({.~ i:&'/') script_path
0!:0 < script_dir , '/code.ijs'

main =: 3 : 0
  args =. 2 }. ARGV
  pos =. 0 $ a:
  iters =. 1
  i =. 0
  while. i < # args do.
    if. ('--iterations' -: > i { args) *. (i + 1) < # args do.
      iters =. 1 >. 0 ". > (i + 1) { args
      i =. i + 2
    else.
      pos =. pos , i { args
      i =. i + 1
    end.
  end.
  raw =. 1!:1 < > 0 { pos
  data =. parse_matrices raw
  lines =. 0 $ a:
  k =. 0
  while. k < iters do.
    lines =. multiply_matrices data
    k =. k + 1
  end.
  i =. 0
  while. i < # lines do.
    echo > i { lines
    i =. i + 1
  end.
  exit 0
)

main ''

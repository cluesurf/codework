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
  max_depth =. 14
  if. 0 < # pos do.
    max_depth =. 0 ". > 0 { pos
  end.
  lines =. 0 $ a:
  k =. 0
  while. k < iters do.
    lines =. run_binary_trees max_depth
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

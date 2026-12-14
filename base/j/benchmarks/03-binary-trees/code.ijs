make_tree =: 3 : 0
  if. y <: 0 do.
    a:
  else.
    (make_tree y - 1) ; (make_tree y - 1)
  end.
)

check_tree =: 3 : 0
  if. y -: a: do.
    1
  else.
    1 + (check_tree > 0 { y) + (check_tree > 1 { y)
  end.
)

run_binary_trees =: 3 : 0
  min_depth =. 4
  eff_max =. (min_depth + 2) >. y
  stretch_depth =. eff_max + 1
  tab =. 9 { a.
  lines =. 0 $ a:

  stretch =. make_tree stretch_depth
  lines =. lines , < 'stretch tree of depth ' , (": stretch_depth) , tab , ' check: ' , (": check_tree stretch)
  stretch =. a:

  long_lived =. make_tree eff_max
  depth =. min_depth
  while. depth <: eff_max do.
    count =. 2 ^ (eff_max - depth + min_depth)
    total =. 0
    i =. 0
    while. i < count do.
      total =. total + check_tree make_tree depth
      i =. i + 1
    end.
    lines =. lines , < (": count) , tab , ' trees of depth ' , (": depth) , tab , ' check: ' , (": total)
    depth =. depth + 2
  end.

  lines , < 'long lived tree of depth ' , (": eff_max) , tab , ' check: ' , (": check_tree long_lived)
)

[loadRaw(flag:boolean) : any ->
  if flag 21 else "bad"]

[doubleCount(n:integer) : integer -> n * 2]

[main() : void ->
  let ok := doubleCount(loadRaw(true)) in
    printf("~A\n", ok)] // loadRaw(false) raises a runtime type_error

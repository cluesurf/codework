-- Shroud to portable IL bytecode and execute on the Euphoria backend VM:
-- eushroud hello.e && eub hello.il
procedure hello(sequence name)
    printf(1, "Hello, %s!\n", {name})
end procedure

hello("Ada")

default mode = 2
default result = ""

label start:
    $ target = "branch_200" if mode == 1 else "branch_300"
    jump expression target

label branch_200:
    $ result = "reached 200"
    return

label branch_300:
    $ result = "reached 300"
    return

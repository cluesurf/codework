type string is int[]

method recordSign(int n, &string[] log):
    if n > 0:
        *log = ["pos"]
    else if n == 0:
        *log = ["zero"]
    else:
        *log = ["neg"]

public export method test():
    &string[] log = new [""]
    recordSign(-5, log)
    assume (*log)[0] == "neg"

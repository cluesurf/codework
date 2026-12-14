init python:
    def record_sign(n, log):
        if n > 0:
            log.append("pos")
        elif n == 0:
            log.append("zero")
        else:
            log.append("neg")

label start:
    $ entries = []
    $ record_sign(3, entries)
    $ record_sign(0, entries)
    $ record_sign(-1, entries)
    return

[indent=4]
uses Gee

def record_sign (n : int, log : list of string)
    if n > 0
        log.add ("pos")
    else if n < 0
        log.add ("neg")
    else
        log.add ("zero")

init
    var log = new list of string
    record_sign (4, log)
    record_sign (0, log)
    record_sign (-2, log)
    print ("%s", string.joinv (", ", log.to_array ()))

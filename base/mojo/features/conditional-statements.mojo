from std.collections import List


fn record_sign(n: Int, mut log: List[String]):
    if n > 0:
        log.append("pos")
    elif n == 0:
        log.append("zero")
    else:
        log.append("neg")


fn main():
    var log = List[String]()
    record_sign(4, log)
    record_sign(0, log)
    record_sign(-9, log)
    for entry in log:
        print(entry)

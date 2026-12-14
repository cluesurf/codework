import std.collection.ArrayList

func recordSign(n: Int64, log: ArrayList<String>): Unit {
    if (n > 0) {
        log.append("pos")
    } else if (n == 0) {
        log.append("zero")
    } else {
        log.append("neg")
    }
}

main() {
    let log = ArrayList<String>()
    recordSign(4, log)
    recordSign(0, log)
    recordSign(-9, log)
    println(log)
}

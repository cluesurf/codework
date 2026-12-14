def makeCounter() {
    var count := 0
    return def counter {
        to increment() { count += 1 }
        to getCount() :int { return count }
    }
}

def actor := makeCounter()
actor <- increment()
actor <- increment()
def total := actor <- getCount()
when (total) -> { println(total) }

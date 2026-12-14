def base := 10

def addBase(x :int) :int {
    return x + base
}

def caller() :int {
    def base := 100
    return addBase(5)
}

println(caller())

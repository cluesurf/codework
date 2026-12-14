Integer.metaClass.divides = { int b -> b % (delegate as int) == 0 }

def divides(int a, int b) {
    a divides b
}

boolean exact = 3 divides 12
boolean nonExact = 5 divides 12
assert exact == true
assert nonExact == false
assert divides(3, 12) == true

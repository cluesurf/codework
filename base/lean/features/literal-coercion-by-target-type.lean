def limit {α : Type} [OfNat α 10] : α := 10

def takeInt32 (x : Int32) : Int32 := x
def takeFloat64 (y : Float) : Float := y

def asInt32 : Int32 := takeInt32 limit
def asFloat64 : Float := takeFloat64 limit

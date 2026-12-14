[indent=4]

class SecretCounter : Object
    private _count : int = 0

    def next () : int
        _count += 1
        return _count

init
    var counter = new SecretCounter ()
    print ("%d %d", counter.next (), counter.next ())

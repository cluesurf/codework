vim9script

class SecretCounter
    var _count: number = 0

    def Next(): number
        this._count += 1
        return this._count
    enddef
endclass

var counter = SecretCounter.new()
echo [counter.Next(), counter.Next()]
# counter._count fails outside the class with E1333

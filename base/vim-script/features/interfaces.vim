vim9script

interface Greeter
    def Greet(name: string): string
endinterface

class FriendlyGreeter implements Greeter
    def Greet(name: string): string
        return $'Hello, {name}!'
    enddef
endclass

var greeter: Greeter = FriendlyGreeter.new()
echo greeter.Greet('Ada')

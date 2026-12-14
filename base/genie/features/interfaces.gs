[indent=4]

interface Greeter : Object
    def abstract greet (name : string) : string

class FriendlyGreeter : Object implements Greeter
    def greet (name : string) : string
        return "Hello, %s!".printf (name)

init
    greeter : Greeter = new FriendlyGreeter ()
    print ("%s", greeter.greet ("Ada"))

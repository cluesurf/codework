import iface

iface Greeter:
  proc greet(name: string): string

type
  FriendlyGreeter = ref object

proc greet(g: FriendlyGreeter, name: string): string =
  "Hello, " & name & "!"

proc welcome(greeter: Greeter): string =
  greeter.greet("Ada")

echo welcome(FriendlyGreeter().to(Greeter))

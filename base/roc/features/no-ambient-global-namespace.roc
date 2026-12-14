module [make_greeter, fake_platform]

# Pure Roc modules have zero ambient globals; external services like clocks
# are passed explicitly as parameters so tests can substitute fake platforms.
make_greeter : { clock : {} -> Str } -> ({} -> Str)
make_greeter = |platform|
    |{}| "hello at $(platform.clock({}))"

fake_platform : { clock : {} -> Str }
fake_platform = { clock: |{}| "12:00" }

hello : {} -> Str
hello = make_greeter(fake_platform)

# Direct global access such as `Clock.now({})` fails as an unbound identifier.
expect hello({}) == "hello at 12:00"

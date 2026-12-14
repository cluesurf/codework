DynamicProxy {
    doesNotUnderstand { |selector ...args|
        ^("called:" ++ selector ++ "(" ++ args.join(", ") ++ ")")
    }
}

// Usage:
// DynamicProxy.new.fetchUser(42).postln; // "called:fetchUser(42)"

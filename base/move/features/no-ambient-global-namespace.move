module demo::no_ambient_global_namespace {
    use std::vector;

    // Move provides no ambient global clock or I/O singletons; dependencies pass explicitly.
    public struct Clock has copy, drop {
        current_time: vector<u8>,
    }

    public struct Platform has copy, drop {
        clock: Clock,
    }

    public struct Greeter has copy, drop {
        platform: Platform,
    }

    public fun hello(self: &Greeter): vector<u8> {
        let mut out = b"hello at ";
        vector::append(&mut out, self.platform.clock.current_time);
        out
    }

    #[test]
    fun test_explicit_platform() {
        let fake_platform = Platform { clock: Clock { current_time: b"12:00" } };
        let greeter = Greeter { platform: fake_platform };
        assert!(greeter.hello() == b"hello at 12:00", 0);
    }
}

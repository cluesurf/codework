sub fetchGreeting(Str $name --> Promise) {
    start {
        await Promise.in(0.01);
        "Hello, $name!"
    }
}

my Str $greeting = await fetchGreeting('Ada');
say $greeting;

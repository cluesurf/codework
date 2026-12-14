access(all) contract HelloState {
    access(all) let version: UInt64
    access(self) let greeting: String

    init(initialGreeting: String) {
        self.version = 1
        self.greeting = initialGreeting
    }

    access(all) view fun getGreeting(): String {
        return self.greeting
    }

    access(all) view fun getVersion(): UInt64 {
        return self.version
    }
}

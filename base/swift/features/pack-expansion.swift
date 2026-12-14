struct Box<T> {
    let value: T
}

func wrapEach<each T>(_ values: repeat each T) -> (repeat Box<each T>) {
    (repeat Box(value: each values))
}

let wrapped = wrapEach(1, "two", true)
print(wrapped.0.value, wrapped.1.value, wrapped.2.value)

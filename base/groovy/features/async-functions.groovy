import java.util.concurrent.CompletableFuture

CompletableFuture<String> fetchGreeting(String name) {
    return CompletableFuture.supplyAsync { "Hello, ${name}!" }
}

String message = fetchGreeting('Ada').join()
assert message == 'Hello, Ada!'
println message

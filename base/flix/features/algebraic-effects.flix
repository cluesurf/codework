eff Ask {
    def ask(): String
}

def greet(): String \ Ask =
    let name = Ask.ask();
    "Hello, ${name}!"

def main(): Unit \ IO =
    let greeting = run {
        greet()
    } with handler Ask {
        def ask(resume) = resume("Ada")
    };
    println(greeting)

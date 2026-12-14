module LspDemo

// rascal-lsp reports inferred signature str(str) and exact source span for greet
public str greet(str name) {
    return "Hello, <name>!";
}

public str callGreet() = greet("Ada");

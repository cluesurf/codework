# Built with `CGO_ENABLED=0 go build ./cmd/mg` into one static executable.
# Run standalone with zero shared libraries: ./mg -exec 'hello(M)' hello.mg
Decl hello(Message) bound [/string].

hello("Hello, Ada!").

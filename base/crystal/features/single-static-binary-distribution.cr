# Build a fully statically linked executable (on musl targets such as Alpine):
# crystal build --release --static -o hello hello.cr
# ldd ./hello -> not a dynamic executable
puts "Hello, Ada!"

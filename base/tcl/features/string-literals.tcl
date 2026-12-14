set greeting "Hello, \"world\"\n"
puts -nonewline $greeting
puts "length=[string length $greeting] endsWithLF=[expr {[string index $greeting end] eq "\n"}]"

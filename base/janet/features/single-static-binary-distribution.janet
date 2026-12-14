# Bundle script and Janet runtime into a single standalone executable:
#   jpm quickbin hello.janet hello
# Static link on musl Linux (`ldd ./hello` reports not a dynamic executable):
#   jpm quickbin --lflags=-static hello.janet hello
(defn main [& _arguments]
  (print "Hello, Ada!"))

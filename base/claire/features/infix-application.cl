divides :: operation(precedence = 20)

[divides(a:integer, b:integer) : boolean ->
  (b mod a = 0)]

[main() : boolean ->
  3 divides 12] // true

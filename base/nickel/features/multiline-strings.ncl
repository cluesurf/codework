let address = m%"
  Line 1
  Line 2
"%
in
let lines = std.string.split "\n" address in
{
  address = address,
  line_count = std.array.length lines,
}

# Record fields in Nickel are lazy and memoized on first read.
let report = {
  total = 42,
  summary = "total=%{std.to_string total}",
  unused = std.fail_with "not evaluated unless accessed",
}
in
{
  first_read = report.summary,
  second_read = report.summary,
}

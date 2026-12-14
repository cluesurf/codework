let scores : { _ : Number } = {
  ada = 95,
  lin = 88,
  sam = 91,
}
in
let updated = std.record.update "lin" 92 scores in
{
  lin = std.record.get "lin" updated,
  ada = std.record.get "ada" updated,
}

let quoted = m%%"
  she said "it's #ok#"
"%%
in
{
  quoted = quoted,
  length = std.string.length quoted,
}

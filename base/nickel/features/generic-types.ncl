let first_or_default : forall a. Array a -> a -> a = fun items fallback =>
  if std.array.length items == 0 then
    fallback
  else
    std.array.first items
in
{
  number_case = first_or_default [10, 20] 0,
  string_case = first_or_default [] "none",
}

let second_value = fun [_, second] => second in
{
  number_case = second_value [10, 42],
  string_case = second_value ["skip", "keep"],
}

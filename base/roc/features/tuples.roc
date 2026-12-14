module [pioneer, first_element, second_element]

pioneer : (Str, U16)
pioneer = ("Ada", 1843)

first_element : Str
first_element = pioneer.0

second_element : U16
second_element = pioneer.1

expect first_element == "Ada"
expect second_element == 1843

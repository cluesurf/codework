let greet = fun { name, punctuation ? "!" } =>
  "Hello, %{name}%{punctuation}"
in
{
  default_greeting = greet { name = "Ada" },
  custom_greeting = greet { name = "Ada", punctuation = "?" },
}

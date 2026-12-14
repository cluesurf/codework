to-report inspect-greeting
  let greeting "Hello, \"world\"\n"
  report (list (length greeting) (last greeting = "\n"))
end

defmodule ConditionalCompilation do
  if match?({:win32, _}, :os.type()) do
    def platform_separator, do: "\\"
  else
    def platform_separator, do: "/"
  end
end

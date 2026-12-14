# Build the runnable escript with `mix escript.build`.
defmodule GreetCli.MixProject do
  use Mix.Project

  def project do
    [
      app: :greet_cli,
      version: "0.1.0",
      escript: [main_module: GreetCli]
    ]
  end
end

defmodule GreetCli do
  def main(_arguments) do
    IO.puts("Hello from greet-cli")
  end
end

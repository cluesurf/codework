# Build with `mix compile` and manage dependencies with Hex via `mix deps.get`.
defmodule HelloDemo.MixProject do
  use Mix.Project

  def project do
    [
      app: :hello_demo,
      version: "0.1.0",
      elixir: "~> 1.17",
      deps: []
    ]
  end
end

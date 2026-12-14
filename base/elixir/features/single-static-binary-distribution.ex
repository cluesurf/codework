# Package a standalone self-contained binary with Burrito: `MIX_ENV=prod mix release`.
defmodule HelloStatic.MixProject do
  use Mix.Project

  def project do
    [
      app: :hello_static,
      version: "0.1.0",
      deps: [{:burrito, "~> 1.1"}],
      releases: [
        hello: [
          steps: [:assemble, &Burrito.wrap/1],
          burrito: [targets: [linux: [os: :linux, cpu: :x86_64]]]
        ]
      ]
    ]
  end
end

defmodule HelloStatic do
  def main do
    IO.puts("Hello, Ada!")
  end
end

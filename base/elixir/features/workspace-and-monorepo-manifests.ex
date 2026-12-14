# Umbrella root `mix.exs` coordinates `apps/math_lib` and `apps/app_bin`.
defmodule Workspace.MixProject do
  use Mix.Project

  def project do
    [
      apps_path: "apps",
      version: "0.1.0",
      lockfile: "mix.lock"
    ]
  end
end

defmodule MathLib do
  def add(left, right), do: left + right
end

defmodule AppBin do
  def run, do: IO.puts(MathLib.add(2, 3))
end

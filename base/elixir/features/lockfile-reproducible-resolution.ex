# `mix deps.get` pins versions and SHA-256 checksums in `mix.lock`.
# Verify in CI with `mix deps.get --check-locked && mix compile`.
defmodule LockedApp.MixProject do
  use Mix.Project

  def project do
    [
      app: :locked_app,
      version: "0.1.0",
      lockfile: "mix.lock",
      deps: [{:helper_lib, "~> 1.0"}]
    ]
  end
end

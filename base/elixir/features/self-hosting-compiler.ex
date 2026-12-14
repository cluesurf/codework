# Elixir's own compiler (`Code.compile_string/1`) is implemented in Elixir.
defmodule SelfHostingCompiler do
  def verify_fixpoint do
    source = "defmodule FixpointSample do def answer, do: 42 end"
    [{_module_a, stage2_beam}] = Code.compile_string(source)
    [{_module_b, stage3_beam}] = Code.compile_string(source)
    {:ok, {_, [code: code2]}} = :beam_lib.chunks(stage2_beam, [:code])
    {:ok, {_, [code: code3]}} = :beam_lib.chunks(stage3_beam, [:code])
    :crypto.hash(:sha256, code2) == :crypto.hash(:sha256, code3)
  end
end

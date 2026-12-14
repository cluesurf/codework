# Compile with `elixirc bytecode-virtual-machine.ex` -> `Elixir.HelloBeam.beam`
# Execute on BEAM with `elixir -e "HelloBeam.main()"`
defmodule HelloBeam do
  def main do
    IO.puts("Hello, Ada!")
  end

  def bytecode_size do
    {__MODULE__, bytecode, _filename} = :code.get_object_code(__MODULE__)
    byte_size(bytecode)
  end
end

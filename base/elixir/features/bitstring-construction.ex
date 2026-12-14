defmodule BitstringConstruction do
  def pack(version, flags, length) do
    <<version::4, flags::4, length::8>>
  end

  def inspect_header do
    header = pack(6, 3, 42)
    {:binary.bin_to_list(header), bit_size(header)}
  end
end

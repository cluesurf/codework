defmodule BitstringMatching do
  def decode(<<version::4, flags::4, length::8, payload::8>>) do
    {version, flags, length, payload}
  end

  def examples do
    {decode(<<0x63, 0x01, 0xFF>>), decode(<<0x40, 0x02, 0x0A>>)}
  end
end

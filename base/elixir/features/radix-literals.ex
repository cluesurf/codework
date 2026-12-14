defmodule RadixLiterals do
  def all_forty_two? do
    binary = 0b101010
    octal = 0o52
    hexadecimal = 0x2A
    binary == 42 and octal == 42 and hexadecimal == 42
  end
end

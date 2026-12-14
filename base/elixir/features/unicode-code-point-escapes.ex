defmodule UnicodeCodePointEscapes do
  def badge do
    "\u{03BB} \u{1F680}"
  end

  def scalar_values do
    String.to_charlist(badge())
  end
end

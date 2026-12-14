defmodule NativeMath do
  @on_load :load_nif

  def load_nif do
    path = Application.app_dir(:native_math, "priv/libnative_math")
    :erlang.load_nif(String.to_charlist(path), 0)
  end

  def c_abs(_value) do
    :erlang.nif_error(:nif_not_loaded)
  end
end

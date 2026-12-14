defmodule LiteralPatterns do
  def http_label(200), do: "ok"
  def http_label(404), do: "not_found"
  def http_label(500), do: "server_error"
  def http_label(_code), do: "other"
end

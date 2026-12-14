defmodule NamedArguments do
  def connect(options) do
    host = Keyword.fetch!(options, :host)
    port = Keyword.fetch!(options, :port)
    tls = Keyword.get(options, :tls, false)
    scheme = if tls, do: "https", else: "http"
    "#{scheme}://#{host}:#{port}"
  end

  def example do
    connect(tls: true, port: 443, host: "example.com")
  end
end

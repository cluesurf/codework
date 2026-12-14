defmodule KeywordValues do
  def inspect_configuration do
    configuration = %{host: "localhost", port: 8080}
    port = Map.fetch!(configuration, :port)
    {port, :port === :port}
  end
end

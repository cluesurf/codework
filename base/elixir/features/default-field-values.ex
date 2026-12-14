defmodule ServerOptions do
  defstruct host: "localhost", port: 8080, tls: false

  def custom_port do
    %ServerOptions{port: 9000}
  end
end

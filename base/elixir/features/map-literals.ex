defmodule MapLiterals do
  def lookup_port(service) do
    ports = %{"http" => 80, "https" => 443, "ssh" => 22}
    ports[service]
  end

  def examples do
    {lookup_port("https"), lookup_port("ssh")}
  end
end

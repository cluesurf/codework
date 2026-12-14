defmodule RuntimeAnnotations do
  Module.register_attribute(__MODULE__, :route, persist: true)

  @route "/health"
  def health_check, do: :ok

  def route_path do
    __MODULE__.__info__(:attributes)
    |> Keyword.get(:route)
    |> List.first()
  end
end

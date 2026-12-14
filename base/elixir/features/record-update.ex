defmodule Profile do
  defstruct [:name, :role, :active]

  def promote do
    original = %Profile{name: "Ada", role: "member", active: true}
    promoted = %{original | role: "admin"}
    {promoted, original.role}
  end
end

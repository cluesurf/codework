defmodule MembershipTests do
  @allowed_roles ["admin", "editor", "viewer"]

  def allowed_role?(role) do
    role in @allowed_roles
  end

  def examples do
    {allowed_role?("editor"), allowed_role?("guest")}
  end
end

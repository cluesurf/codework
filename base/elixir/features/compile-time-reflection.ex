defmodule ReflectionUser do
  defstruct [:id, :name]
end

defmodule CompileTimeReflection do
  defmacro field_names(struct_alias) do
    module = Macro.expand(struct_alias, __CALLER__)

    module.__struct__()
    |> Map.from_struct()
    |> Map.keys()
    |> Enum.map(&Atom.to_string/1)
  end

  defmacro field_count(struct_alias) do
    module = Macro.expand(struct_alias, __CALLER__)
    module.__struct__() |> Map.from_struct() |> map_size()
  end
end

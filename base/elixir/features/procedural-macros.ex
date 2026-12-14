defmodule GetterMacro do
  defmacro make_getters(fields) do
    definitions =
      for field <- fields do
        getter_name = String.to_atom("get_#{field}")

        quote do
          def unquote(getter_name)(struct), do: Map.fetch!(struct, unquote(field))
        end
      end

    {:__block__, [], definitions}
  end
end

defmodule Point do
  require GetterMacro

  defstruct [:x, :y]
  GetterMacro.make_getters([:x, :y])
end

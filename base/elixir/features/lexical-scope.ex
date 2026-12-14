defmodule LexicalScope do
  def make_add_base do
    base = 10
    fn value -> value + base end
  end

  def call_with_local_base do
    add_base = make_add_base()
    base = 100
    {add_base.(5), base}
  end
end

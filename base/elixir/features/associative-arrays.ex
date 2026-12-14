defmodule AssociativeArrays do
  def lookup_updated_score(name) do
    scores = %{"ada" => 95, "lin" => 88, "sam" => 91}
    updated = Map.put(scores, "lin", 92)
    updated[name]
  end

  def examples do
    {lookup_updated_score("lin"), lookup_updated_score("ada")}
  end
end

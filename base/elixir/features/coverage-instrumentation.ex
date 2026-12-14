# Run `mix test --cover` to record per-line execution coverage.
defmodule Classifier do
  def classify(number) when number > 0, do: :positive
  def classify(_number), do: :non_positive
end

defmodule ClassifierTest do
  use ExUnit.Case

  test "covers positive branch only" do
    assert Classifier.classify(5) == :positive
  end
end

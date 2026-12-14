defmodule PatternMatching do
  def classify_score(100), do: "perfect"
  def classify_score(score) when score in 80..99, do: "strong"
  def classify_score(score) when score in 60..79, do: "passing"
  def classify_score(_), do: "retry"
end

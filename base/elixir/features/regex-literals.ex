defmodule RegexLiterals do
  @semver_pattern ~r/^\d+\.\d+\.\d+$/

  def matches?(input) do
    Regex.match?(@semver_pattern, input)
  end

  def examples do
    {matches?("1.4.2"), matches?("v1.4")}
  end
end

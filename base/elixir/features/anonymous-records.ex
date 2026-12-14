defmodule AnonymousRecords do
  def format_summary(%{name: name, score: score}) do
    "#{name}: #{score}"
  end

  def example do
    format_summary(%{name: "Ada", score: 95})
  end
end

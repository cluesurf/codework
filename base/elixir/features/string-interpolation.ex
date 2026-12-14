defmodule StringInterpolation do
  def format_status(name, unread_count) do
    "Hello, #{name} (#{unread_count} unread)"
  end
end

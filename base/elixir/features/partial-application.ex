defmodule PartialApplication do
  def format_tag(prefix, text) do
    prefix <> text
  end

  def example do
    info_log = &format_tag("[info] ", &1)
    info_log.("ready")
  end
end

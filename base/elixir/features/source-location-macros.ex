defmodule SourceLocationMacros do
  def log_here do
    "#{Path.basename(__ENV__.file)}:#{__ENV__.line}"
  end
end

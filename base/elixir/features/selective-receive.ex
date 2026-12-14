defmodule SelectiveReceive do
  def receive_high_then_low do
    send(self(), {"low", 1})
    send(self(), {"high", 9})

    high =
      receive do
        {"high", value} -> value
      end

    low =
      receive do
        {"low", value} -> value
      end
    [high, low]
  end
end

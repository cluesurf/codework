defmodule LocationTransparentMessaging do
  def echo_loop do
    receive do
      {:ping, reply_to} ->
        send(reply_to, "pong")
        echo_loop()
    end
  end

  def send_ping(target_pid) do
    send(target_pid, {:ping, self()})

    receive do
      reply -> reply
    after
      1_000 -> :timeout
    end
  end
end

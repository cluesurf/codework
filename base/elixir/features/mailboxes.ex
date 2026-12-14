defmodule Mailboxes do
  def drain_mailbox do
    parent = self()

    worker =
      spawn(fn ->
        values =
          Enum.map(1..3, fn _ ->
            receive do
              {_tag, value} -> value
            end
          end)

        send(parent, {:drained, values})
      end)

    send(worker, {"first", 1})
    send(worker, {"second", 2})
    send(worker, {"third", 3})

    receive do
      {:drained, values} -> values
    end
  end
end

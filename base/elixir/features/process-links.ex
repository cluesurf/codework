defmodule ProcessLinks do
  def trap_linked_crash do
    Process.flag(:trap_exit, true)
    child = spawn_link(fn -> exit("boom") end)

    receive do
      {:EXIT, ^child, reason} -> reason
    end
  end
end

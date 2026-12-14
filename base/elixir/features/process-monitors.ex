defmodule ProcessMonitors do
  def observe_worker_exit do
    {worker_pid, monitor_ref} = spawn_monitor(fn -> exit("done") end)

    receive do
      {:DOWN, ^monitor_ref, :process, ^worker_pid, reason} -> reason
    end
  end
end

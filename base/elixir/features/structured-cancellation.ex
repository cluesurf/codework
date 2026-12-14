defmodule StructuredCancellation do
  def run_scope(fail_fast) do
    parent = self()
    slow_worker = Task.async(fn -> run_worker(parent, fail_fast) end)
    fast_task = Task.async(fn -> if fail_fast, do: {:error, :failed_fast}, else: :ok end)

    case Task.await(fast_task) do
      {:error, reason} ->
        Task.shutdown(slow_worker, 500)
        {:error, reason, receive_cancelled()}

      :ok ->
        {:ok, Task.await(slow_worker)}
    end
  end

  defp run_worker(_parent, false), do: :completed

  defp run_worker(parent, true) do
    Process.flag(:trap_exit, true)
    receive do {:EXIT, _from, _reason} -> send(parent, {:cancelled, true}) end
  end

  defp receive_cancelled do
    receive do
      {:cancelled, flag} -> flag
    after
      100 -> false
    end
  end
end

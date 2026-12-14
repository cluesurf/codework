defmodule SharedPolyglotVmHosting do
  def erlang_queue_size do
    queue = :queue.new()
    queue = :queue.in("alpha", queue)
    queue = :queue.in("beta", queue)
    :queue.len(queue)
  end
end

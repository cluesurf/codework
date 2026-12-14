Code.require_file("code.exs", __DIR__)

defmodule ConcurrentTasksHarness do
  def main do
    case System.argv() do
      [raw_base_url, jobs_path | rest] ->
        concurrency =
          case rest do
            [raw_conc | _] -> max(1, parse_int(raw_conc, 4))
            [] -> 4
          end

        case File.read(jobs_path) do
          {:ok, bytes} ->
            if String.valid?(bytes) do
              results = ConcurrentTasks.run(raw_base_url, bytes, concurrency)

              {ok_count, fail_count, checksum} =
                Enum.reduce(results, {0, 0, 0}, fn {id, outcome}, {ok_n, fail_n, total} ->
                  case outcome do
                    {:ok, value} ->
                      IO.puts("#{id} ok #{value}")
                      {ok_n + 1, fail_n, total + value}

                    {:http_error, status} ->
                      IO.puts("#{id} http_error #{status}")
                      {ok_n, fail_n + 1, total}

                    :timeout ->
                      IO.puts("#{id} timeout")
                      {ok_n, fail_n + 1, total}
                  end
                end)

              IO.puts("completed #{ok_count} failed #{fail_count} checksum #{checksum}")
            else
              IO.puts(:stderr, "Jobs file is not valid UTF-8: #{jobs_path}")
              System.halt(1)
            end

          {:error, _reason} ->
            IO.puts(:stderr, "Failed to read jobs file: #{jobs_path}")
            System.halt(1)
        end

      _ ->
        IO.puts(:stderr, "Usage: test.exs <base_url> <jobs_file> <concurrency>")
        System.halt(1)
    end
  end

  defp parse_int(text, default) do
    case Integer.parse(text) do
      {value, ""} -> value
      _ -> default
    end
  end
end

ConcurrentTasksHarness.main()

defmodule ConcurrentTasks do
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
              base_url = String.trim_trailing(raw_base_url, "/")
              jobs = parse_jobs(bytes)

              :inets.start()

              :httpc.set_options(
                max_sessions: concurrency,
                max_keep_alive_length: 0,
                max_pipeline_length: 0
              )

              results =
                jobs
                |> Task.async_stream(
                  fn job -> run_job(base_url, job) end,
                  max_concurrency: concurrency,
                  ordered: false,
                  timeout: :infinity
                )
                |> Enum.map(fn {:ok, result} -> result end)
                |> Enum.sort(fn {id1, _}, {id2, _} -> id1 <= id2 end)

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
        IO.puts(:stderr, "Usage: main.exs <base_url> <jobs_file> <concurrency>")
        System.halt(1)
    end
  end

  defp parse_int(text, default) do
    case Integer.parse(text) do
      {value, ""} -> value
      _ -> default
    end
  end

  defp parse_jobs(text) do
    text
    |> String.split("\n")
    |> Enum.reduce([], fn raw, acc ->
      line = String.trim(raw)

      if line == "" or String.starts_with?(line, "#") do
        acc
      else
        case String.split(line) do
          [id, timeout_raw | _] ->
            case Integer.parse(timeout_raw) do
              {timeout_ms, ""} -> [{id, timeout_ms} | acc]
              _ -> acc
            end

          _ ->
            acc
        end
      end
    end)
    |> :lists.reverse()
  end

  defp run_job(base_url, {id, timeout_ms}) do
    url = String.to_charlist("#{base_url}/job/#{id}")
    headers = [{String.to_charlist("connection"), String.to_charlist("close")}]
    http_options = [timeout: timeout_ms, connect_timeout: timeout_ms]
    request_options = [body_format: :binary, sync: true]

    outcome =
      case :httpc.request(:get, {url, headers}, http_options, request_options) do
        {:ok, {{_version, 200, _reason}, _resp_headers, body}} ->
          case Integer.parse(String.trim(body)) do
            {value, ""} -> {:ok, value}
            _ -> :timeout
          end

        {:ok, {{_version, status, _reason}, _resp_headers, _body}} ->
          {:http_error, status}

        {:error, _reason} ->
          :timeout
      end

    {id, outcome}
  end
end

ConcurrentTasks.main()

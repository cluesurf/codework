defmodule ConcurrentTasks do
  def run(raw_base_url, text, concurrency) do
    base_url = String.trim_trailing(raw_base_url, "/")
    jobs = parse_jobs(text)

    :inets.start()

    :httpc.set_options(
      max_sessions: concurrency,
      max_keep_alive_length: 0,
      max_pipeline_length: 0
    )

    jobs
    |> Task.async_stream(
      fn job -> run_job(base_url, job) end,
      max_concurrency: concurrency,
      ordered: false,
      timeout: :infinity
    )
    |> Enum.map(fn {:ok, result} -> result end)
    |> Enum.sort(fn {id1, _}, {id2, _} -> id1 <= id2 end)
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

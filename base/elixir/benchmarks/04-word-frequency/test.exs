Code.require_file("code.exs", __DIR__)

defmodule WordFrequencyHarness do
  def main do
    case System.argv() do
      [file_path | rest] ->
        top_n =
          case rest do
            [raw_top | _] -> max(0, parse_int(raw_top, 10))
            [] -> 10
          end

        case File.read(file_path) do
          {:ok, bytes} ->
            {top_entries, total, unique} = WordFrequency.count(bytes, top_n)

            Enum.each(top_entries, fn {word, count} ->
              IO.puts("#{word} #{count}")
            end)

            IO.puts("total #{total} unique #{unique}")

          {:error, _reason} ->
            IO.puts(:stderr, "Failed to read file: #{file_path}")
            System.halt(1)
        end

      [] ->
        IO.puts(:stderr, "Usage: test.exs <input_file> [top_n]")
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

WordFrequencyHarness.main()

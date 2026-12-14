Code.require_file("code.exs", __DIR__)

defmodule ExpressionEvaluatorHarness do
  def main do
    case System.argv() do
      [file_path | _] ->
        case File.read(file_path) do
          {:ok, bytes} ->
            if String.valid?(bytes) do
              bytes
              |> String.split("\n")
              |> Enum.each(fn raw ->
                line = String.trim(raw)

                if line != "" and not String.starts_with?(line, "#") do
                  case ExpressionEvaluator.evaluate_line(line) do
                    {:ok, value} -> IO.puts("ok #{format_fixed6(value)}")
                    {:error, err} -> IO.puts("error #{ExpressionEvaluator.error_tag(err)}")
                  end
                end
              end)
            else
              IO.puts(:stderr, "Input file is not valid UTF-8: #{file_path}")
              System.halt(1)
            end

          {:error, _reason} ->
            IO.puts(:stderr, "Failed to read file: #{file_path}")
            System.halt(1)
        end

      [] ->
        IO.puts(:stderr, "Usage: test.exs <input_file>")
        System.halt(1)
    end
  end

  defp format_fixed6(value) do
    normalized = if abs(value) < 1.0e-12, do: 0.0, else: value
    formatted = :erlang.float_to_binary(normalized, decimals: 6)
    if formatted == "-0.000000", do: "0.000000", else: formatted
  end
end

ExpressionEvaluatorHarness.main()

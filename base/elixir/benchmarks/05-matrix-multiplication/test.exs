Code.require_file("code.exs", __DIR__)

defmodule MatrixMultiplicationHarness do
  def main do
    case System.argv() do
      [file_path | _] ->
        case File.read(file_path) do
          {:ok, bytes} ->
            case MatrixMultiplication.solve(bytes) do
              {:ok, size, trace, sum, c00, cmid, clast} ->
                IO.puts("size #{size}")
                IO.puts("trace #{format_fixed6(trace)}")
                IO.puts("sum #{format_fixed6(sum)}")
                IO.puts("corners #{format_fixed6(c00)} #{format_fixed6(cmid)} #{format_fixed6(clast)}")

              :error ->
                IO.puts(:stderr, "Malformed matrix file: #{file_path}")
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

MatrixMultiplicationHarness.main()

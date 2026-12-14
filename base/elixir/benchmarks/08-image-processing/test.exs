Code.require_file("code.exs", __DIR__)

defmodule ImageProcessingHarness do
  def main do
    case System.argv() do
      [input_path, output_path, raw_w, raw_h | rest] ->
        workers =
          case rest do
            [raw_workers | _] -> max(1, parse_int(raw_workers, 1))
            [] -> 1
          end

        with {:ok, out_w} <- parse_pos_int(raw_w),
             {:ok, out_h} <- parse_pos_int(raw_h),
             {:ok, raw_bytes} <- File.read(input_path),
             {:ok, pgm, min_byte, max_byte, mean, pixel_sum} <-
               ImageProcessing.process(raw_bytes, out_w, out_h, workers) do
          case File.write(output_path, pgm) do
            :ok ->
              IO.puts("dimensions #{out_w}x#{out_h} min #{min_byte} max #{max_byte} mean #{format_fixed4(mean)} sum #{pixel_sum}")

            {:error, _reason} ->
              IO.puts(:stderr, "Failed to write output PGM: #{output_path}")
              System.halt(1)
          end
        else
          _ ->
            IO.puts(:stderr, "Invalid arguments, unreadable input, or invalid P6 PPM: #{input_path}")
            System.halt(1)
        end

      _ ->
        IO.puts(:stderr, "Usage: test.exs <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
        System.halt(1)
    end
  end

  defp parse_int(text, default) do
    case Integer.parse(text) do
      {value, ""} -> value
      _ -> default
    end
  end

  defp parse_pos_int(text) do
    case Integer.parse(text) do
      {value, ""} when value > 0 -> {:ok, value}
      _ -> :error
    end
  end

  defp format_fixed4(value) do
    normalized = if abs(value) < 1.0e-12, do: 0.0, else: value
    formatted = :erlang.float_to_binary(normalized, decimals: 4)
    if formatted == "-0.0000", do: "0.0000", else: formatted
  end
end

ImageProcessingHarness.main()

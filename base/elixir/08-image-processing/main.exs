defmodule ImageProcessing do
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
             {:ok, in_w, in_h, payload} <- parse_p6(raw_bytes) do
          gray = payload |> rgb_to_gray(in_w * in_h, []) |> List.to_tuple()

          resized =
            out_h
            |> run_row_stripes(workers, fn y0, y1 ->
              resize_rows(gray, in_w, in_h, out_w, out_h, y0, y1, [])
            end)
            |> List.to_tuple()

          blurred =
            out_h
            |> run_row_stripes(workers, fn y0, y1 ->
              blur_rows(resized, out_w, out_h, y0, y1, [])
            end)
            |> List.to_tuple()

          edges =
            out_h
            |> run_row_stripes(workers, fn y0, y1 ->
              sobel_rows(blurred, out_w, out_h, y0, y1, [])
            end)

          {min_v, max_v} =
            case edges do
              [first | tail] -> find_min_max(tail, first, first)
              [] -> {0.0, 0.0}
            end

          span = max_v - min_v
          {pixel_bytes, min_byte, max_byte, pixel_sum} =
            normalize_pixels(edges, min_v, span, 255, 0, 0, [])

          header = "P5\n#{out_w} #{out_h}\n255\n"
          pgm = IO.iodata_to_binary([header, :erlang.list_to_binary(pixel_bytes)])

          case File.write(output_path, pgm) do
            :ok ->
              mean = pixel_sum / (out_w * out_h)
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
        IO.puts(:stderr, "Usage: main.exs <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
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

  defp is_pnm_space(byte), do: byte in [?\s, ?\t, ?\n, ?\r]

  defp skip_comment(<<?\n, rest::binary>>), do: rest
  defp skip_comment(<<_byte, rest::binary>>), do: skip_comment(rest)
  defp skip_comment(<<>>), do: <<>>

  defp skip_pnm_ws(<<byte, rest::binary>> = bytes) do
    cond do
      is_pnm_space(byte) -> skip_pnm_ws(rest)
      byte == ?# -> skip_pnm_ws(skip_comment(rest))
      true -> bytes
    end
  end

  defp skip_pnm_ws(<<>>), do: <<>>

  defp read_pnm_token(<<byte, rest::binary>> = bytes, acc) do
    if is_pnm_space(byte) or byte == ?# do
      {acc |> :lists.reverse() |> :erlang.list_to_binary(), bytes}
    else
      read_pnm_token(rest, [byte | acc])
    end
  end

  defp read_pnm_token(<<>>, acc) do
    {acc |> :lists.reverse() |> :erlang.list_to_binary(), <<>>}
  end

  defp read_pnm_tokens(bytes, 0, acc) do
    {:ok, :lists.reverse(acc), bytes}
  end

  defp read_pnm_tokens(bytes, remaining, acc) do
    trimmed = skip_pnm_ws(bytes)
    {token, rest} = read_pnm_token(trimmed, [])

    if token == "" do
      :error
    else
      read_pnm_tokens(rest, remaining - 1, [token | acc])
    end
  end

  defp parse_p6(bytes) do
    case read_pnm_tokens(bytes, 4, []) do
      {:ok, ["P6", w_str, h_str, max_str], after_maxval} ->
        with {:ok, width} <- parse_pos_int(w_str),
             {:ok, height} <- parse_pos_int(h_str),
             {:ok, 255} <- parse_pos_int(max_str),
             <<_ws, payload::binary>> <- after_maxval,
             true <- byte_size(payload) >= width * height * 3 do
          {:ok, width, height, payload}
        else
          _ -> :error
        end

      _ ->
        :error
    end
  end

  defp rgb_to_gray(_bytes, 0, acc), do: :lists.reverse(acc)

  defp rgb_to_gray(<<r, g, b, rest::binary>>, remaining, acc) do
    lum = 0.299 * r + 0.587 * g + 0.114 * b
    rgb_to_gray(rest, remaining - 1, [lum | acc])
  end

  defp rgb_to_gray(_bytes, _remaining, acc), do: :lists.reverse(acc)

  defp clamp_int(value, lo, _hi) when value < lo, do: lo
  defp clamp_int(value, _lo, hi) when value > hi, do: hi
  defp clamp_int(value, _lo, _hi), do: value

  defp build_stripes(total_rows, _chunk, start, acc) when start >= total_rows do
    :lists.reverse(acc)
  end

  defp build_stripes(total_rows, chunk, start, acc) do
    stop = min(start + chunk, total_rows)
    build_stripes(total_rows, chunk, stop, [{start, stop} | acc])
  end

  defp run_row_stripes(total_rows, workers, work) do
    active = min(workers, total_rows)

    if active <= 1 do
      work.(0, total_rows)
    else
      chunk = div(total_rows + active - 1, active)

      total_rows
      |> build_stripes(chunk, 0, [])
      |> Task.async_stream(
        fn {y0, y1} -> work.(y0, y1) end,
        max_concurrency: active,
        ordered: true,
        timeout: :infinity
      )
      |> Enum.flat_map(fn {:ok, rows} -> rows end)
    end
  end

  defp resize_rows(_gray, _in_w, _in_h, _out_w, _out_h, dy, y_end, acc) when dy >= y_end do
    :lists.reverse(acc)
  end

  defp resize_rows(gray, in_w, in_h, out_w, out_h, dy, y_end, acc) do
    sy = if out_h > 1, do: dy * (in_h - 1) / (out_h - 1), else: 0.0
    y0 = trunc(:math.floor(sy))
    y1 = min(y0 + 1, in_h - 1)
    fy = sy - y0
    next_acc = resize_row_cols(gray, in_w, out_w, y0 * in_w, y1 * in_w, fy, 0, acc)
    resize_rows(gray, in_w, in_h, out_w, out_h, dy + 1, y_end, next_acc)
  end

  defp resize_row_cols(_gray, _in_w, out_w, _row_y0, _row_y1, _fy, dx, acc) when dx >= out_w do
    acc
  end

  defp resize_row_cols(gray, in_w, out_w, row_y0, row_y1, fy, dx, acc) do
    sx = if out_w > 1, do: dx * (in_w - 1) / (out_w - 1), else: 0.0
    x0 = trunc(:math.floor(sx))
    x1 = min(x0 + 1, in_w - 1)
    fx = sx - x0
    one_minus_fx = 1.0 - fx
    one_minus_fy = 1.0 - fy

    v00 = elem(gray, row_y0 + x0)
    v10 = elem(gray, row_y0 + x1)
    v01 = elem(gray, row_y1 + x0)
    v11 = elem(gray, row_y1 + x1)

    blended =
      one_minus_fx * one_minus_fy * v00 +
        fx * one_minus_fy * v10 +
        one_minus_fx * fy * v01 +
        fx * fy * v11

    resize_row_cols(gray, in_w, out_w, row_y0, row_y1, fy, dx + 1, [blended | acc])
  end

  defp gauss_weight(-2), do: 1.0
  defp gauss_weight(2), do: 1.0
  defp gauss_weight(-1), do: 4.0
  defp gauss_weight(1), do: 4.0
  defp gauss_weight(0), do: 6.0

  defp blur_rows(_src, _width, _height, y, y_end, acc) when y >= y_end do
    :lists.reverse(acc)
  end

  defp blur_rows(src, width, height, y, y_end, acc) do
    next_acc = blur_row_cols(src, width, width - 1, height - 1, y, 0, acc)
    blur_rows(src, width, height, y + 1, y_end, next_acc)
  end

  defp blur_row_cols(_src, width, _max_x, _max_y, _y, x, acc) when x >= width do
    acc
  end

  defp blur_row_cols(src, width, max_x, max_y, y, x, acc) do
    value = blur_kernel_y(src, width, max_x, max_y, x, y, -2, 0.0)
    blur_row_cols(src, width, max_x, max_y, y, x + 1, [value | acc])
  end

  defp blur_kernel_y(_src, _width, _max_x, _max_y, _x, _y, ky, acc) when ky > 2 do
    acc / 256.0
  end

  defp blur_kernel_y(src, width, max_x, max_y, x, y, ky, acc) do
    sy = clamp_int(y + ky, 0, max_y)
    wy = gauss_weight(ky)
    next_acc = blur_kernel_x(src, sy * width, max_x, x, wy, -2, acc)
    blur_kernel_y(src, width, max_x, max_y, x, y, ky + 1, next_acc)
  end

  defp blur_kernel_x(_src, _row_base, _max_x, _x, _wy, kx, acc) when kx > 2 do
    acc
  end

  defp blur_kernel_x(src, row_base, max_x, x, wy, kx, acc) do
    sx = clamp_int(x + kx, 0, max_x)
    pixel = elem(src, row_base + sx)
    weight = wy * gauss_weight(kx)
    blur_kernel_x(src, row_base, max_x, x, wy, kx + 1, acc + pixel * weight)
  end

  defp sobel_rows(_src, _width, _height, y, y_end, acc) when y >= y_end do
    :lists.reverse(acc)
  end

  defp sobel_rows(src, width, height, y, y_end, acc) do
    max_y = height - 1
    ym1 = clamp_int(y - 1, 0, max_y) * width
    y0 = y * width
    yp1 = clamp_int(y + 1, 0, max_y) * width
    next_acc = sobel_row_cols(src, width, width - 1, ym1, y0, yp1, 0, acc)
    sobel_rows(src, width, height, y + 1, y_end, next_acc)
  end

  defp sobel_row_cols(_src, width, _max_x, _ym1, _y0, _yp1, x, acc) when x >= width do
    acc
  end

  defp sobel_row_cols(src, width, max_x, ym1, y0, yp1, x, acc) do
    xm1 = clamp_int(x - 1, 0, max_x)
    xp1 = clamp_int(x + 1, 0, max_x)

    p00 = elem(src, ym1 + xm1)
    p10 = elem(src, ym1 + x)
    p20 = elem(src, ym1 + xp1)
    p01 = elem(src, y0 + xm1)
    p21 = elem(src, y0 + xp1)
    p02 = elem(src, yp1 + xm1)
    p12 = elem(src, yp1 + x)
    p22 = elem(src, yp1 + xp1)

    gx = -p00 + p20 - 2.0 * p01 + 2.0 * p21 - p02 + p22
    gy = -p00 - 2.0 * p10 - p20 + p02 + 2.0 * p12 + p22
    mag = :math.sqrt(gx * gx + gy * gy)

    sobel_row_cols(src, width, max_x, ym1, y0, yp1, x + 1, [mag | acc])
  end

  defp find_min_max([], min_v, max_v), do: {min_v, max_v}

  defp find_min_max([head | tail], min_v, max_v) do
    find_min_max(tail, min(min_v, head), max(max_v, head))
  end

  defp normalize_pixels([], _min_v, _span, min_byte, max_byte, sum, acc) do
    {:lists.reverse(acc), min_byte, max_byte, sum}
  end

  defp normalize_pixels([mag | rest], min_v, span, min_byte, max_byte, sum, acc) do
    byte =
      if span < 1.0e-12 do
        0
      else
        scaled = trunc(:math.floor((mag - min_v) * 255.0 / span + 0.5))
        clamp_int(scaled, 0, 255)
      end

    normalize_pixels(
      rest,
      min_v,
      span,
      min(min_byte, byte),
      max(max_byte, byte),
      sum + byte,
      [byte | acc]
    )
  end

  defp format_fixed4(value) do
    normalized = if abs(value) < 1.0e-12, do: 0.0, else: value
    formatted = :erlang.float_to_binary(normalized, decimals: 4)
    if formatted == "-0.0000", do: "0.0000", else: formatted
  end
end

ImageProcessing.main()

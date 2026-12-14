defmodule ExpressionEvaluator do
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
                  with {:ok, expr} <- parse_line(line),
                       {:ok, value} <- eval_expr(expr, %{}) do
                    IO.puts("ok #{format_fixed6(value)}")
                  else
                    {:error, err} -> IO.puts("error #{error_tag(err)}")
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
        IO.puts(:stderr, "Usage: main.exs <input_file>")
        System.halt(1)
    end
  end

  defp is_ws(byte), do: byte in [?\s, ?\t, ?\n, ?\r, ?\v, ?\f]

  defp is_alpha_or_underscore(byte) do
    (byte >= ?A and byte <= ?Z) or (byte >= ?a and byte <= ?z) or byte == ?_
  end

  defp is_digit(byte), do: byte >= ?0 and byte <= ?9

  defp tokenize(<<byte, rest::binary>>, current, acc) do
    cond do
      is_ws(byte) ->
        case current do
          [] -> tokenize(rest, [], acc)
          _ -> tokenize(rest, [], [token_from_rev(current) | acc])
        end

      byte == ?( or byte == ?) ->
        paren = if byte == ?(, do: "(", else: ")"

        case current do
          [] -> tokenize(rest, [], [paren | acc])
          _ -> tokenize(rest, [], [paren, token_from_rev(current) | acc])
        end

      true ->
        tokenize(rest, [byte | current], acc)
    end
  end

  defp tokenize(<<>>, [], acc), do: :lists.reverse(acc)

  defp tokenize(<<>>, current, acc) do
    :lists.reverse([token_from_rev(current) | acc])
  end

  defp token_from_rev(bytes) do
    bytes |> :lists.reverse() |> :erlang.list_to_binary()
  end

  defp identifier?(<<first, rest::binary>>) do
    is_alpha_or_underscore(first) and ident_rest?(rest)
  end

  defp identifier?(_), do: false

  defp ident_rest?(<<byte, rest::binary>>) do
    (is_alpha_or_underscore(byte) or is_digit(byte)) and ident_rest?(rest)
  end

  defp ident_rest?(<<>>), do: true

  defp number_literal?(<<?-, rest::binary>>), do: check_int_digits(rest, false)
  defp number_literal?(bytes), do: check_int_digits(bytes, false)

  defp check_int_digits(<<byte, rest::binary>>, seen_digit) do
    cond do
      is_digit(byte) -> check_int_digits(rest, true)
      byte == ?. and seen_digit -> check_frac_digits(rest, false)
      true -> false
    end
  end

  defp check_int_digits(<<>>, seen_digit), do: seen_digit

  defp check_frac_digits(<<byte, rest::binary>>, _seen_digit) do
    if is_digit(byte), do: check_frac_digits(rest, true), else: false
  end

  defp check_frac_digits(<<>>, seen_digit), do: seen_digit

  defp parse_number(token) do
    case Float.parse(token) do
      {value, ""} -> {:ok, value}
      _ -> {:error, :syntax_error}
    end
  end

  defp parse_line(line) do
    tokens = tokenize(line, [], [])

    case parse_expr(tokens) do
      {:ok, expr, []} -> {:ok, expr}
      {:ok, _expr, _trailing} -> {:error, :syntax_error}
      {:error, _} = err -> err
    end
  end

  defp parse_expr([]), do: {:error, :syntax_error}
  defp parse_expr([")" | _]), do: {:error, :syntax_error}
  defp parse_expr(["(" | rest]), do: parse_list_expr(rest)

  defp parse_expr([atom | rest]) do
    cond do
      number_literal?(atom) ->
        with {:ok, value} <- parse_number(atom) do
          {:ok, {:number, value}, rest}
        end

      identifier?(atom) ->
        {:ok, {:var, atom}, rest}

      true ->
        {:error, :syntax_error}
    end
  end

  defp parse_arg_list([], _acc), do: {:error, :syntax_error}

  defp parse_arg_list([")" | rest], acc) do
    {:ok, :lists.reverse(acc), rest}
  end

  defp parse_arg_list(tokens, acc) do
    with {:ok, arg, after_arg} <- parse_expr(tokens) do
      parse_arg_list(after_arg, [arg | acc])
    end
  end

  defp parse_list_expr([]), do: {:error, :syntax_error}
  defp parse_list_expr([")" | _]), do: {:error, :syntax_error}

  defp parse_list_expr(["let", name | after_name]) do
    if identifier?(name) do
      with {:ok, value_expr, after_value} <- parse_expr(after_name),
           {:ok, body_expr, after_body} <- parse_expr(after_value) do
        case after_body do
          [")" | rest] -> {:ok, {:let, name, value_expr, body_expr}, rest}
          _ -> {:error, :syntax_error}
        end
      end
    else
      {:error, :syntax_error}
    end
  end

  defp parse_list_expr(["let" | _]), do: {:error, :syntax_error}

  defp parse_list_expr(["call", name | after_name]) do
    if identifier?(name) do
      with {:ok, args, rest} <- parse_arg_list(after_name, []) do
        {:ok, {:call, name, args}, rest}
      end
    else
      {:error, :syntax_error}
    end
  end

  defp parse_list_expr(["call" | _]), do: {:error, :syntax_error}

  defp parse_list_expr(["neg" | after_head]) do
    with {:ok, args, rest} <- parse_arg_list(after_head, []) do
      case args do
        [single] -> {:ok, {:neg, single}, rest}
        _ -> {:error, :arity_mismatch}
      end
    end
  end

  defp parse_list_expr([op | after_head]) when op in ["+", "-", "*", "/"] do
    with {:ok, args, rest} <- parse_arg_list(after_head, []) do
      case args do
        [left, right] -> {:ok, {:bin, op, left, right}, rest}
        _ -> {:error, :arity_mismatch}
      end
    end
  end

  defp parse_list_expr(_), do: {:error, :syntax_error}

  defp builtin_arity("abs"), do: {:ok, 1}
  defp builtin_arity(name) when name in ["min", "max", "pow"], do: {:ok, 2}
  defp builtin_arity("clamp"), do: {:ok, 3}
  defp builtin_arity(_), do: {:error, :unknown_function}

  defp eval_expr({:number, value}, _env), do: {:ok, value}

  defp eval_expr({:var, name}, env) do
    case Map.fetch(env, name) do
      {:ok, value} -> {:ok, value}
      :error -> {:error, :unbound_variable}
    end
  end

  defp eval_expr({:neg, inner}, env) do
    with {:ok, value} <- eval_expr(inner, env) do
      {:ok, -value}
    end
  end

  defp eval_expr({:bin, op, left_expr, right_expr}, env) do
    with {:ok, left} <- eval_expr(left_expr, env),
         {:ok, right} <- eval_expr(right_expr, env) do
      try do
        case op do
          "+" -> {:ok, left + right}
          "-" -> {:ok, left - right}
          "*" -> {:ok, left * right}
          "/" ->
            if right == 0.0 do
              {:error, :division_by_zero}
            else
              {:ok, left / right}
            end
        end
      rescue
        ArithmeticError -> {:error, :division_by_zero}
      end
    end
  end

  defp eval_expr({:let, name, value_expr, body_expr}, env) do
    with {:ok, value} <- eval_expr(value_expr, env) do
      eval_expr(body_expr, Map.put(env, name, value))
    end
  end

  defp eval_expr({:call, name, args}, env) do
    with {:ok, expected_arity} <- builtin_arity(name) do
      if length(args) != expected_arity do
        {:error, :arity_mismatch}
      else
        with {:ok, values} <- eval_list(args, env, []) do
          try do
            case {name, values} do
              {"abs", [x]} -> {:ok, abs(x)}
              {"min", [a, b]} -> {:ok, min(a, b)}
              {"max", [a, b]} -> {:ok, max(a, b)}
              {"pow", [a, b]} -> {:ok, :math.pow(a, b)}
              {"clamp", [x, lo, hi]} -> {:ok, min(max(x, lo), hi)}
            end
          rescue
            ArithmeticError -> {:error, :division_by_zero}
          end
        end
      end
    end
  end

  defp eval_list([], _env, acc), do: {:ok, :lists.reverse(acc)}

  defp eval_list([head | tail], env, acc) do
    with {:ok, value} <- eval_expr(head, env) do
      eval_list(tail, env, [value | acc])
    end
  end

  defp error_tag(:syntax_error), do: "syntax_error"
  defp error_tag(:unbound_variable), do: "unbound_variable"
  defp error_tag(:unknown_function), do: "unknown_function"
  defp error_tag(:arity_mismatch), do: "arity_mismatch"
  defp error_tag(:division_by_zero), do: "division_by_zero"

  defp format_fixed6(value) do
    normalized = if abs(value) < 1.0e-12, do: 0.0, else: value
    formatted = :erlang.float_to_binary(normalized, decimals: 6)
    if formatted == "-0.000000", do: "0.000000", else: formatted
  end
end

ExpressionEvaluator.main()

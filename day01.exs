defmodule Day01 do
  def read_input do
    "day1_input"
    |> File.read!()
    |> String.split()
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, count} -> count end, :desc)
    |> Enum.take(3)
    |> Enum.map(fn {num, _} -> num end)
    |> Enum.product()
  end
end

IO.inspect(Day01.read_input())

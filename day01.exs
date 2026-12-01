defmodule Day01 do
  def read_input do
    input =
      File.read!("day1_input")
      |> String.split("\n", trim: true)
      |> Enum.map(&String.to_integer/1)
      |> Enum.frequencies()
      |> Enum.sort_by(fn {_, count} -> count end, :desc)
      |> Enum.take(3)
      |> Enum.map(fn {num, _} -> num end)
      |> Enum.product()

    IO.inspect(input)
  end
end

Day01.read_input()

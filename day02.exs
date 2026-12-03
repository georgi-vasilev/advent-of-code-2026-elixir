defmodule Day02 do
  @pattern "roygbv"
  def solve(path) do
    input = path |> File.read!() |> String.trim()
    {distance(input), longest_distance(input)}
  end

  def distance(input, pattern \\ @pattern) do
    idx =
      pattern
      |> String.graphemes()
      |> Enum.with_index()
      |> Map.new()

    size = map_size(idx)

    input
    |> String.graphemes()
    |> Enum.reduce({0, 0}, fn char, {position, total} ->
      target = Map.fetch!(idx, char)
      {target, total + Integer.mod(target - position - 1, size) + 1}
    end)
    |> elem(1)
  end

  def longest_distance(input, pattern \\ @pattern) do
    [_start | rest] = String.graphemes(pattern)
    size = length(rest) + 1
    present = input |> String.graphemes() |> MapSet.new()

    lowest =
      rest
      |> Enum.with_index(1)
      |> Enum.find_value(size, fn {colour, k} -> if colour in present, do: k end)

    size * String.length(input) - (size - lowest)
  end
end

IO.inspect(Day02.solve("day2_input"))

defmodule Day02 do
  @pattern "roygbv"
  def solve do
    "day2_input"
    |> File.read!()
    |> String.trim()
    |> calculate_distance(@pattern)
  end

  def calculate_distance(input, pattern) do
    input
    |> String.graphemes()
    |> move(String.graphemes(pattern), 0, 0)
  end

  defp move([], _pattern, _position, distance), do: distance

  defp move([next | rest], pattern, position, distance) do
    {new_position, steps} = find_next(pattern, next, position, 0)

    move(rest, pattern, new_position, distance + steps)
  end

  defp find_next(pattern, target, position, steps) do
    next_position = position + 1
    index = rem(next_position, length(pattern))
    current = Enum.at(pattern, index)

    if current == target do
      {next_position, steps + 1}
    else
      find_next(pattern, target, next_position, steps + 1)
    end
  end
end

IO.inspect(Day02.solve())

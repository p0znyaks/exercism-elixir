defmodule Darts do
  @outer_circle_square 100
  @middle_circle_square 25
  @inner_circle_square 1
  @type position :: {number, number}

  @doc """
  Calculate the score of a single dart hitting a target
  """
  @spec score(position) :: integer
  def score({x, y}) do
    distance_square = calculate_distance_square(x, y)
    points_by_distance(distance_square)
  end

  defp calculate_distance_square(x, y), do: x * x + y * y

  defp points_by_distance(distance_square) when distance_square <= @inner_circle_square, do: 10
  defp points_by_distance(distance_square) when distance_square <= @middle_circle_square, do: 5
  defp points_by_distance(distance_square) when distance_square <= @outer_circle_square, do: 1
  defp points_by_distance(_), do: 0
end

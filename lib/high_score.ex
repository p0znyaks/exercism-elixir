defmodule HighScore do
  @default_score 0

  def new, do: %{}

  def add_player(scores, name, score \\ @default_score) do
    Map.put(scores, name, score)
  end

  def remove_player(scores, name), do: Map.delete(scores, name)

  def reset_score(scores, name), do: add_player(scores, name)

  def update_score(scores, name, score) do
    current = Map.get(scores, name, @default_score)
    add_player(scores, name, current + score)
  end

  def get_players(scores), do: Map.keys(scores)
end

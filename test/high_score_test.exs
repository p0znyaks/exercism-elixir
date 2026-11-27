defmodule HighScoreTest do
  use ExUnit.Case

  test "new creates empty scores" do
    assert HighScore.new() == %{}
  end

  test "add_player adds player with score" do
    assert HighScore.add_player(%{}, "Dave", 100) == %{"Dave" => 100}
    assert HighScore.add_player(%{}, "Dave") == %{"Dave" => 0}
  end

  test "remove_player removes player" do
    scores = %{"Dave" => 100, "Anna" => 50}
    assert HighScore.remove_player(scores, "Dave") == %{"Anna" => 50}
  end

  test "reset_score resets player score to zero" do
    scores = %{"Dave" => 100}
    assert HighScore.reset_score(scores, "Dave") == %{"Dave" => 0}
  end

  test "update_score updates player score" do
    scores = %{"Dave" => 100}
    assert HighScore.update_score(scores, "Dave", 50) == %{"Dave" => 150}
    assert HighScore.update_score(%{}, "Dave", 50) == %{"Dave" => 50}
  end

  test "get_players returns player names" do
    scores = %{"Dave" => 100, "Anna" => 50}
    assert Enum.sort(HighScore.get_players(scores)) == ["Anna", "Dave"]
  end
end

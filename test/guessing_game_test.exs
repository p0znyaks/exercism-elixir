defmodule GuessingGameTest do
  use ExUnit.Case

  test "compare returns Correct when guess matches secret number" do
    assert GuessingGame.compare(7, 7) == "Correct"
  end

  test "compare returns Too high when guess is above secret number" do
    assert GuessingGame.compare(7, 9) == "Too high"
  end

  test "compare returns Too less when guess is below secret number" do
    assert GuessingGame.compare(7, 5) == "Too low"
  end

  test "compare returns So close when guess is one away" do
    assert GuessingGame.compare(7, 8) == "So close"
    assert GuessingGame.compare(7, 6) == "So close"
  end

  test "compare returns Make a guess when guess is not an integer" do
    assert GuessingGame.compare(7, :no_guess) == "Make a guess"
    assert GuessingGame.compare(7, true) == "Make a guess"
    assert GuessingGame.compare(:no_guess, :no_guess) == "Make a guess"
    assert GuessingGame.compare(7) == "Make a guess"
  end
end

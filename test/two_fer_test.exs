defmodule TwoFerTest do
  use ExUnit.Case

  test "two_fer returns default message" do
    assert TwoFer.two_fer() == "One for you, one for me."
  end

  test "two_fer returns message for name" do
    assert TwoFer.two_fer("Alice") == "One for Alice, one for me."
  end
end

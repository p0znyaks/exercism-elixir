defmodule AcronymTest do
  use ExUnit.Case

  test "abbreviate returns acronym" do
    assert Acronym.abbreviate("Portable Network Graphics") == "PNG"
    assert Acronym.abbreviate("Ruby on Rails") == "ROR"
    assert Acronym.abbreviate("First In, First Out") == "FIFO"
    assert Acronym.abbreviate("Complementary metal-oxide semiconductor") == "CMOS"
  end
end

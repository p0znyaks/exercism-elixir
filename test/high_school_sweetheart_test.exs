defmodule HighSchoolSweetheartTest do
  use ExUnit.Case

  test "first_letter returns first letter" do
    assert HighSchoolSweetheart.first_letter("Jane") == "J"
    assert HighSchoolSweetheart.first_letter("  Jane  ") == "J"
  end

  test "initial returns uppercase initial with dot" do
    assert HighSchoolSweetheart.initial("jane") == "J."
    assert HighSchoolSweetheart.initial("  robert  ") == "R."
  end

  test "initials returns initials for full name" do
    assert HighSchoolSweetheart.initials("Jane Doe") == "J. D."
    assert HighSchoolSweetheart.initials("robert smith") == "R. S."
  end

  test "pair returns heart pair" do
    assert HighSchoolSweetheart.pair("Jane Doe", "John Smith") ==
             """
             ❤-------------------❤
             |  J. D.  +  J. S.  |
             ❤-------------------❤
             """
  end
end

defmodule ResistorColorTest do
  use ExUnit.Case

  test "code returns value for color" do
    assert ResistorColor.code(:black) == 0
    assert ResistorColor.code(:brown) == 1
    assert ResistorColor.code(:red) == 2
    assert ResistorColor.code(:orange) == 3
    assert ResistorColor.code(:yellow) == 4
    assert ResistorColor.code(:green) == 5
    assert ResistorColor.code(:blue) == 6
    assert ResistorColor.code(:violet) == 7
    assert ResistorColor.code(:grey) == 8
    assert ResistorColor.code(:white) == 9
  end
end

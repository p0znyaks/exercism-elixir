defmodule LasagnaTest do
  use ExUnit.Case

  test "expected_minutes_in_oven returns 40" do
    assert Lasagna.expected_minutes_in_oven() == 40
  end

  test "remaining_minutes_in_oven returns remaining minutes" do
    assert Lasagna.remaining_minutes_in_oven(30) == 10
  end

  test "preparation_time_in_minutes returns preparation time" do
    assert Lasagna.preparation_time_in_minutes(2) == 4
  end

  test "total_time_in_minutes returns total time" do
    assert Lasagna.total_time_in_minutes(3, 30) == 36
  end

  test "alarm returns Ding!" do
    assert Lasagna.alarm() == "Ding!"
  end
end

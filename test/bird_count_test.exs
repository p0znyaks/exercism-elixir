defmodule BirdCountTest do
  use ExUnit.Case

  test "today returns first element" do
    assert BirdCount.today([5, 2, 3]) == 5
    assert BirdCount.today([]) == nil
  end

  test "increment_day_count increments first element" do
    assert BirdCount.increment_day_count([5, 2, 3]) == [6, 2, 3]
    assert BirdCount.increment_day_count([]) == [1]
  end

  test "has_day_without_birds? checks for zero" do
    assert BirdCount.has_day_without_birds?([5, 0, 3]) == true
    assert BirdCount.has_day_without_birds?([5, 2, 3]) == false
    assert BirdCount.has_day_without_birds?([]) == false
  end

  test "total sums all counts" do
    assert BirdCount.total([]) == 0
    assert BirdCount.total([4, 0, 9, 0, 5]) == 18
  end

  test "busy_days counts days with 5 or more birds" do
    assert BirdCount.busy_days([]) == 0
    assert BirdCount.busy_days([4, 5, 0, 6, 3]) == 2
  end
end

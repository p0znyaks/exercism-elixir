defmodule KitchenCalculatorTest do
  use ExUnit.Case

  test "get_volume returns volume" do
    assert KitchenCalculator.get_volume({:cup, 2.0}) == 2.0
  end

  test "to_milliliter converts to milliliters" do
    assert KitchenCalculator.to_milliliter({:milliliter, 2.5}) == {:milliliter, 2.5}
    assert KitchenCalculator.to_milliliter({:cup, 2.5}) == {:milliliter, 600.0}
    assert KitchenCalculator.to_milliliter({:fluid_ounce, 2.5}) == {:milliliter, 75.0}
    assert KitchenCalculator.to_milliliter({:teaspoon, 2.5}) == {:milliliter, 12.5}
    assert KitchenCalculator.to_milliliter({:tablespoon, 2.5}) == {:milliliter, 37.5}
  end

  test "from_milliliter converts from milliliters" do
    assert KitchenCalculator.from_milliliter({:milliliter, 250.0}, :milliliter) ==
             {:milliliter, 250.0}

    assert KitchenCalculator.from_milliliter({:milliliter, 250.0}, :cup) == {:cup, 250.0 / 240}

    assert KitchenCalculator.from_milliliter({:milliliter, 250.0}, :fluid_ounce) ==
             {:fluid_ounce, 250.0 / 30}

    assert KitchenCalculator.from_milliliter({:milliliter, 250.0}, :teaspoon) ==
             {:teaspoon, 250.0 / 5}

    assert KitchenCalculator.from_milliliter({:milliliter, 250.0}, :tablespoon) ==
             {:tablespoon, 250.0 / 15}
  end

  test "convert converts between units" do
    assert KitchenCalculator.convert({:teaspoon, 9}, :tablespoon) == {:tablespoon, 3.0}
    assert KitchenCalculator.convert({:cup, 1}, :milliliter) == {:milliliter, 240.0}
    assert KitchenCalculator.convert({:tablespoon, 2}, :teaspoon) == {:teaspoon, 6.0}
  end
end

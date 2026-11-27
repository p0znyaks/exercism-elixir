defmodule FreelancerRatesTest do
  use ExUnit.Case

  test "daily_rate calculates daily rate" do
    assert FreelancerRates.daily_rate(60) == 480.0
  end

  test "apply_discount applies discount" do
    assert FreelancerRates.apply_discount(150, 10) == 135.0
  end

  test "monthly_rate calculates discounted monthly rate" do
    assert FreelancerRates.monthly_rate(77, 10.5) == 12_130
  end

  test "days_in_budget calculates days in budget" do
    assert FreelancerRates.days_in_budget(20_000, 80, 11.0) == 35.1
  end
end

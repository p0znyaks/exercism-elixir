defmodule FreelancerRates do
  @daily_billable_hours 8.0
  @monthly_billable_days 22

  def daily_rate(hourly_rate) do
    @daily_billable_hours * hourly_rate
  end

  def apply_discount(before_discount, discount) do
    before_discount - before_discount * discount / 100
  end

  def monthly_rate(hourly_rate, discount) do
    monthly_rate = @monthly_billable_days * daily_rate(hourly_rate)
    ceil(apply_discount(monthly_rate, discount))
  end

  def days_in_budget(budget, hourly_rate, discount) do
    daily_rate_discounted = apply_discount(daily_rate(hourly_rate), discount)
    Float.floor(budget / daily_rate_discounted, 1)
  end
end

defmodule FreelancerRatesTest do
  480.0 = FreelancerRates.daily_rate(60)
  135.0 = FreelancerRates.apply_discount(150, 10)
  12130 = FreelancerRates.monthly_rate(77, 10.5)
  35.1 = FreelancerRates.days_in_budget(20000, 80, 11.0)
end

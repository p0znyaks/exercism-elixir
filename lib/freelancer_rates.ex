defmodule FreelancerRates do
  @daily_billable_hours 8.0
  @monthly_billable_days 22

  def daily_rate(hourly_rate), do: @daily_billable_hours * hourly_rate

  def apply_discount(before_discount, discount) do
    before_discount * (100 - discount) / 100
  end

  def monthly_rate(hourly_rate, discount) do
    hourly_rate
    |> daily_rate()
    |> Kernel.*(@monthly_billable_days)
    |> apply_discount(discount)
    |> ceil()
  end

  def days_in_budget(budget, hourly_rate, discount) do
    daily_rate_discounted =
      hourly_rate
      |> daily_rate()
      |> apply_discount(discount)

    Float.floor(budget / daily_rate_discounted, 1)
  end
end

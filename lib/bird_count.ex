defmodule BirdCount do
  @spec today([integer()]) :: integer() | nil
  def today([head | _]), do: head
  def today([]), do: nil

  @spec increment_day_count([integer()]) :: [integer()]
  def increment_day_count([head | tail]), do: [head + 1 | tail]
  def increment_day_count([]), do: [1]

  @spec has_day_without_birds?([integer()]) :: boolean()
  def has_day_without_birds?(list), do: 0 in list
  # def has_day_without_birds?([0 | _tail]), do: true
  # def has_day_without_birds?([_head | tail]), do: has_day_without_birds?(tail)
  # def has_day_without_birds?([]), do: false

  @spec total([integer()]) :: non_neg_integer()
  def total(list), do: Enum.sum(list)
  #   def total(list), do: do_total(list, 0)
  #
  #   defp do_total([head | tail], acc), do: do_total(tail, acc + head)
  #   defp do_total([], acc), do: acc

  @spec busy_days([integer()]) :: non_neg_integer()
  def busy_days(list), do: Enum.count(list, &(&1 >= 5))
  #   def busy_days(list), do: do_busy_days(list, 0)
  #
  #   defp do_busy_days([head | tail], acc) when head >= 5, do: do_busy_days(tail, acc + 1)
  #   defp do_busy_days([_head | tail], acc), do: do_busy_days(tail, acc)
  #   defp do_busy_days([], acc), do: acc
end

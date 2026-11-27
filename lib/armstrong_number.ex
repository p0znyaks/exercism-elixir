defmodule ArmstrongNumber do
  @moduledoc """
  Provides a way to validate whether or not a number is an Armstrong number
  """

  #   @spec valid?(term()) :: boolean()
  #   def valid?(number) when is_integer(number) and number >= 0 do
  #     power = count_digits(number, 0)
  #     number == armstrong_sum(number, power, 0)
  #   end
  #
  #   def valid?(_), do: false
  #
  #   defp count_digits(0, 0), do: 1
  #   defp count_digits(0, acc), do: acc
  #
  #   defp count_digits(number, acc) do
  #     count_digits(div(number, 10), acc + 1)
  #   end
  #
  #   defp armstrong_sum(0, _, acc), do: acc
  #
  #   defp armstrong_sum(number, power, acc) do
  #     remainder = rem(number, 10)
  #     armstrong_sum(div(number, 10), power, acc + Integer.pow(remainder, power))
  #   end

  @spec valid?(term()) :: boolean()
  def valid?(number) when is_integer(number) and number >= 0 do
    digits = Integer.digits(number)
    power = length(digits)

    number == Enum.reduce(digits, 0, fn digit, acc -> acc + Integer.pow(digit, power) end)
  end
end

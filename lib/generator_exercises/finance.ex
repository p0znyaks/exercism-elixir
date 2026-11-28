defmodule GeneratorExercises.Finance do
  @spec summarize_by_currency([atom()], list()) :: %{optional(atom()) => number()}
  def summarize_by_currency(allowed_currencies, transactions) do
    # allowed_currencies = MapSet.new(allowed_currencies)

    for {:tx, currency, :completed, amount} <- transactions,
        currency in allowed_currencies,
        reduce: %{} do
      acc -> Map.update(acc, currency, amount, &(&1 + amount))
    end

    # for currency <- allowed_currencies,
    #     {:tx, ^currency, :completed, amount} <- transactions,
    #     reduce: %{} do
    #   acc -> Map.update(acc, currency, amount, &(&1 + amount))
    # end
  end
end

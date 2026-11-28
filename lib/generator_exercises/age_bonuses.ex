defmodule GeneratorExercises.AgeBonuses do
  @spec calculate_age_bonuses(list()) :: list()
  def calculate_age_bonuses(list) do
    for {:ok, age} <- list, age >= 18, do: age * 10
  end
end

defmodule GeneratorExercises.AgeBonusesTest do
  use ExUnit.Case

  alias GeneratorExercises.AgeBonuses

  test "returns bonuses only for adult users and ignores errors" do
    input = [{:ok, 25}, {:error, :timeout}, {:ok, 15}, {:ok, 30}, {:error, :not_found}]
    assert AgeBonuses.calculate_age_bonuses(input) == [250, 300]
  end

  test "includes users who are exactly 18 years old" do
    input = [{:ok, 17}, {:ok, 18}, {:ok, 19}]
    assert AgeBonuses.calculate_age_bonuses(input) == [180, 190]
  end

  test "returns an empty list when all users are underage" do
    input = [{:ok, 10}, {:ok, 16}, {:ok, 17}]
    assert AgeBonuses.calculate_age_bonuses(input) == []
  end

  test "returns an empty list when all entries are errors" do
    input = [{:error, :timeout}, {:error, :invalid_data}]
    assert AgeBonuses.calculate_age_bonuses(input) == []
  end

  test "returns an empty list for an empty input list" do
    assert AgeBonuses.calculate_age_bonuses([]) == []
  end
end

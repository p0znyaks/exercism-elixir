defmodule GeneratorExercises.AccessControl do
  @spec grant_access(list(), list()) :: [String.t()]
  def grant_access(users, roles) do
    for {:user, name, is_active} <- users,
        {_, role_name, ^is_active} <- roles,
        do: "#{name}: #{role_name}"
  end
end

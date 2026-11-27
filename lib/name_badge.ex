defmodule NameBadge do
  def print(id, name, department) do
    id_prefix = if id, do: "[#{id}] - ", else: ""
    department_suffix = if department, do: String.upcase(department), else: "OWNER"
    "#{id_prefix}#{name} - #{department_suffix}"
  end
end

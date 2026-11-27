defmodule NameBadgeTest do
  use ExUnit.Case

  test "print returns badge with id and department" do
    assert NameBadge.print(455, "Mary M. Brown", "MARKETING") == "[455] - Mary M. Brown - MARKETING"
  end

  test "print returns badge without id" do
    assert NameBadge.print(nil, "Mary M. Brown", "MARKETING") == "Mary M. Brown - MARKETING"
  end

  test "print returns owner badge when department is missing" do
    assert NameBadge.print(1, "Anna Johnson", nil) == "[1] - Anna Johnson - OWNER"
  end

  test "print returns owner badge without id and department" do
    assert NameBadge.print(nil, "Anna Johnson", nil) == "Anna Johnson - OWNER"
  end
end

defmodule UsernameTest do
  use ExUnit.Case

  test "sanitize keeps lowercase letters and underscores" do
    assert Username.sanitize(~c"john_doe") == ~c"john_doe"
  end

  test "sanitize removes invalid characters" do
    assert Username.sanitize(~c"John Doe123!") == ~c"ohnoe"
  end

  test "sanitize substitutes german characters" do
    assert Username.sanitize(~c"cäcilie_öße") == ~c"caecilie_oesse"
  end

  test "sanitize handles empty charlist" do
    assert Username.sanitize(~c"") == ~c""
  end
end

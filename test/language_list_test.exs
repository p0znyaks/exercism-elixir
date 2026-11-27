defmodule LanguageListTest do
  use ExUnit.Case

  test "new creates empty list" do
    assert LanguageList.new() == []
  end

  test "add adds language to list" do
    assert LanguageList.add([], "Clojure") == ["Clojure"]
    assert LanguageList.add(["Clojure"], "Haskell") == ["Haskell", "Clojure"]
  end

  test "remove removes first language" do
    assert LanguageList.remove(["Haskell", "Clojure"]) == ["Clojure"]
  end

  test "first returns first language" do
    assert LanguageList.first(["Haskell", "Clojure"]) == "Haskell"
  end

  test "count returns number of languages" do
    assert LanguageList.count([]) == 0
    assert LanguageList.count(["Haskell"]) == 1
    assert LanguageList.count(["Haskell", "Clojure"]) == 2
  end

  test "functional_list? checks for Elixir" do
    assert LanguageList.functional_list?([]) == false
    assert LanguageList.functional_list?(["Clojure", "Elixir"]) == true
    assert LanguageList.functional_list?(["Clojure", "Haskell"]) == false
  end
end

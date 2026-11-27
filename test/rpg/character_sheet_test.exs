defmodule RPG.CharacterSheetTest do
  use ExUnit.Case
  alias ExUnit.CaptureIO, as: CIO
  alias RPG.CharacterSheet

  test "welcome prints welcome message" do
    assert CIO.capture_io(fn -> CharacterSheet.welcome() end) ==
             "Welcome! Let's fill out your character sheet together.\n"
  end

  test "ask_name returns trimmed name" do
    CIO.capture_io("Jane\n", fn ->
      assert CharacterSheet.ask_name() == "Jane"
    end)
  end

  test "ask_class returns trimmed class" do
    CIO.capture_io("wizard\n", fn ->
      assert CharacterSheet.ask_class() == "wizard"
    end)
  end

  test "ask_level returns integer level" do
    CIO.capture_io("2\n", fn ->
      assert CharacterSheet.ask_level() == 2
    end)
  end

  test "run returns character map" do
    CIO.capture_io("Jane\nwizard\n2\n", fn ->
      assert CharacterSheet.run() == %{class: "wizard", level: 2, name: "Jane"}
    end)
  end
end

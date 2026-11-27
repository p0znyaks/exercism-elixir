defmodule LogLevelTest do
  use ExUnit.Case

  test "to_label returns label for level" do
    assert LogLevel.to_label(0, false) == :trace
    assert LogLevel.to_label(0, true) == :unknown
    assert LogLevel.to_label(1, false) == :debug
    assert LogLevel.to_label(2, false) == :info
    assert LogLevel.to_label(3, false) == :warning
    assert LogLevel.to_label(4, false) == :error
    assert LogLevel.to_label(5, false) == :fatal
    assert LogLevel.to_label(5, true) == :unknown
  end

  test "alert_recipient returns recipient" do
    assert LogLevel.alert_recipient(-1, true) == :dev1
    assert LogLevel.alert_recipient(0, false) == false
    assert LogLevel.alert_recipient(4, false) == :ops
    assert LogLevel.alert_recipient(5, false) == :ops
    assert LogLevel.alert_recipient(6, false) == :dev2
  end
end

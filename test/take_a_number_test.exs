defmodule TakeANumberTest do
  use ExUnit.Case

  test "start returns a pid" do
    pid = TakeANumber.start()
    assert is_pid(pid)
    send(pid, :stop)
  end

  test "take_a_number returns incrementing numbers" do
    pid = TakeANumber.start()

    send(pid, {:take_a_number, self()})
    assert_receive 1

    send(pid, {:take_a_number, self()})
    assert_receive 2

    send(pid, :stop)
  end

  test "report_state returns current state" do
    pid = TakeANumber.start()

    send(pid, {:report_state, self()})
    assert_receive 0

    send(pid, {:take_a_number, self()})
    assert_receive 1

    send(pid, {:report_state, self()})
    assert_receive 1

    send(pid, :stop)
  end
end

defmodule Username do
  def sanitize([?ä | tail]), do: [?a, ?e | sanitize(tail)]
  def sanitize([?ö | tail]), do: [?o, ?e | sanitize(tail)]
  def sanitize([?ü | tail]), do: [?u, ?e | sanitize(tail)]
  def sanitize([?ß | tail]), do: [?s, ?s | sanitize(tail)]
  def sanitize([head | tail]) when head in ?a..?z or head == ?_, do: [head | sanitize(tail)]
  def sanitize([_ | tail]), do: sanitize(tail)
  def sanitize([]), do: []
end

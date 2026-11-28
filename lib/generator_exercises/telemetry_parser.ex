defmodule GeneratorExercises.TelemetryParser do
  @spec parse_packets([non_neg_integer()], bitstring()) :: %{
          optional(non_neg_integer()) => [String.t()]
        }

  # allowed_ids = [101, 250, 909]
  # stream = <<2, 101, "OK", 0, 250, "", 4, 101, "FAIL", 2, 101, "OK", 2, 909, "OK", 2, 500, "OK">>

  def parse_packets(allowed_sensor_id, stream) do
    for <<len::8, id::16, payload::binary-size(len) <- stream>>,
        len != 0,
        id in allowed_sensor_id,
        reduce: %{} do
      acc -> Map.update(acc, id, [payload], &[payload | &1])
    end
    |> Map.new(fn {id, payload} -> {id, Enum.reverse(payload)} end)
  end
end

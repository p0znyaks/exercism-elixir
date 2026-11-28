defmodule GeneratorExercises.Permissions do
  @spec collect_active_endpoints([map()]) :: %{optional(String.t()) => :public | :internal}
  def collect_active_endpoints(services) do
    for %{name: service_name, status: :online, endpoints: endpoints} <- services,
        {_, path, access, true} <- endpoints,
        access in [:public, :internal],
        into: %{},
        do: {"#{service_name}:#{path}", access}
  end
end

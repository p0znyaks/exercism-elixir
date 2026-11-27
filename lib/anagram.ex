defmodule Anagram do
  @doc """
  Returns all candidates that are anagrams of, but not equal to, 'base'.
  """

  #   @spec match_base(String.t(), [String.t()]) :: [String.t()]
  #   def match_base(base, candidates) do
  #     base_downcase = String.downcase(base)
  #     base_frequencies = frequencies_split_reduce(base_downcase)
  #
  #     Enum.filter(candidates, fn candidate ->
  #       candidate_downcase = String.downcase(candidate)
  #
  #       byte_size(base_downcase) == byte_size(candidate_downcase) and
  #         base_downcase != candidate_downcase and
  #         base_frequencies == frequencies_split_reduce(candidate_downcase)
  #     end)
  #   end
  #
  #   defp frequencies_split_reduce(string) do
  #     string
  #     |> String.split("", trim: true)
  #     |> Enum.reduce(%{}, fn char, acc ->
  #       Map.update(acc, char, 1, &(&1 + 1))
  #     end)
  #   end

  @spec match_recursive(String.t(), [String.t()]) :: [String.t()]
  def match_recursive(base, candidates) do
    base_downcase = String.downcase(base)
    base_frequencies = frequencies(base_downcase)

    Enum.filter(candidates, fn candidate ->
      candidate_downcase = String.downcase(candidate)

      byte_size(base_downcase) == byte_size(candidate_downcase) and
        base_downcase != candidate_downcase and
        base_frequencies == frequencies(candidate_downcase)
    end)
  end

  defp frequencies(string), do: do_frequencies(string, %{})
  defp do_frequencies(<<>>, acc), do: acc

  defp do_frequencies(<<head::utf8, rest::binary>>, acc) do
    do_frequencies(rest, Map.update(acc, head, 1, &(&1 + 1)))
  end
end

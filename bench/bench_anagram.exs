base = "orchestra"

inputs = %{
  "1. Смешанный список (реальный кейс)" =>
    List.duplicate(["cashregister", "Carthorse", "radishes", "Orchestra", "banana", "a"], 1_000)
    |> List.flatten(),
  "2. Только слова той же длины (нагрузка на частоты)" =>
    List.duplicate(
      ["Carthorse", "orchidses", "somewords", "anotherone" |> String.slice(0, 9)],
      1_500
    )
    |> List.flatten(),
  "3. Короткий список (как в юнит-тестах)" => [
    "cashregister",
    "Carthorse",
    "radishes",
    "Orchestra"
  ]
}

Benchee.run(
  %{
    "match_base (split + reduce)" => fn candidates ->
      Anagram.match_base(base, candidates)
    end,
    "match_recursive (binary tail-rec)" => fn candidates ->
      Anagram.match_recursive(base, candidates)
    end
  },
  inputs: inputs,
  warmup: 3,
  time: 5,
  memory_time: 2,
  reduction_time: 2
)

inputs = %{
  "1. Small (3 digits - 153)" => 153,
  "2. Medium (9 digits - 146511208)" => 146_511_208,
  "3. Large (25 digits - 128468643043731391252)" => 128_468_643_043_731_391_252,
  "4. Huge (39 digits - max Armstrong)" => 115_132_219_018_763_992_565_095_597_973_971_522_401
}

Benchee.run(
  %{
    "Tail Recursion (zero-alloc)" => fn number -> ArmstrongNumber.valid?(number) end,
    "Enum.reduce + Integer.digits" => fn number -> ArmstrongNumber.valid_reduce?(number) end
  },
  inputs: inputs,
  warmup: 3,
  time: 5,
  memory_time: 2,
  reduction_time: 2
)

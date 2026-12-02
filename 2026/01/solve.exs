sorted = File.read!("input.txt")
|> String.split("\n")
|> Enum.map(fn i -> String.to_integer(i) end)
|> Enum.frequencies()
|> Enum.sort_by(fn {_k, v} -> v end, :desc)

part_a = sorted |> Enum.slice(0..2) |> Enum.map(fn {k, _v} -> k end) |> Enum.product
IO.puts("Part a: #{part_a}")

part_b = sorted |> Enum.slice(-3..-1) |> Enum.map(fn {k, _v} -> k end) |> Enum.product
IO.puts("Part b: #{part_b}")

i = File.read!("input.txt")

c = %{"r" => 0, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5}
p = "r" <> i |> String.graphemes
a = Enum.zip(p, tl(p))
|> Enum.map(
  fn {x, y} ->
    d = c[y] - c[x]
    if d <= 0, do: d + 6, else: d
  end
  )
|> Enum.sum
IO.puts("Part a: #{a}")

f = i
|> String.graphemes
|> Enum.frequencies
|> Enum.map(fn {_x, y} -> (6 * y) end)
|> Enum.sum
b = f - 5
IO.puts("Part b: #{b}")

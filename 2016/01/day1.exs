{:ok, content} = File.read("input")
lines = String.split(content, ", ", trim: true)
IO.puts(:erlang.type(lines))

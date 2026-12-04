import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/string
import simplifile

pub fn load_data(name: String) -> List(Int) {
  let assert Ok(contents) = simplifile.read(name)
  contents
  |> string.trim
  |> string.split("\n")
  |> list.filter_map(int.parse)
}

pub fn count_to_dict(d: dict.Dict(Int, Int), v: Int) -> dict.Dict(Int, Int) {
  let inc = fn(x) {
    case x {
      option.Some(i) -> i + 1
      option.None -> 1
    }
  }
  dict.upsert(d, v, inc)
}

fn part1() -> Int {
  load_data("src/d01/01.txt")
  |> list.fold(dict.new(), count_to_dict)
  |> dict.to_list()
  |> list.sort(fn(t1, t2) { int.compare(t2.1, t1.1) })
  |> fn(sorted) {
    case sorted {
      [v1, v2, v3, ..] -> v1.0 * v2.0 * v3.0
      _ -> panic as "Expected 3 values"
    }
  }
}

fn part2() -> Int {
  load_data("src/d01/01.txt")
  |> list.fold(dict.new(), count_to_dict)
  |> dict.to_list()
  |> list.sort(fn(t1, t2) { int.compare(t1.1, t2.1) })
  |> fn(sorted) {
    case sorted {
      [v1, v2, v3, ..] -> v1.0 * v2.0 * v3.0
      _ -> panic as "Expected 3 values"
    }
  }
}

pub fn main() {
  io.println("Part 1: " <> int.to_string(part1()))
  io.println("Part 2: " <> int.to_string(part2()))
}

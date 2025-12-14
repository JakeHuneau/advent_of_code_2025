import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/set
import gleam/string
import simplifile

fn check_id(id: Int) -> Int {
  let id_str = int.to_string(id)

  id_str
  |> string.length()
  |> fn(length) {
    case length % 2 == 0 {
      True -> {
        let mid = length / 2
        case
          string.drop_start(id_str, mid)
          == string.drop_end(id_str, length - mid)
        {
          True -> id
          False -> 0
        }
      }
      False -> 0
    }
  }
}

fn process_range(range: String) -> Int {
  string.split(range, "-")
  |> fn(parts) {
    case parts {
      [start_str, end_str] -> {
        let assert Ok(start) = int.parse(start_str)
        let assert Ok(end) = int.parse(end_str)
        list.range(start, end)
        |> list.fold(0, fn(acc, id) { acc + check_id(id) })
      }
      _ -> 0
    }
  }
}

fn has_repeats(s: String) -> Bool {
  let len = string.length(s)
  let chars = string.to_graphemes(s)

  // Get all sizes except full length
  list.range(1, len - 1)
  // Only get evenly spaced sizes
  |> list.filter(fn(size) { len % size == 0 })
  |> list.any(fn(size) {
    list.sized_chunk(chars, size)
    |> list.map(string.concat)
    |> set.from_list
    |> set.size()
    == 1
  })
}

fn part_2(range: String) -> Int {
  string.split(range, "-")
  |> fn(parts) {
    case parts {
      [start_str, end_str] -> {
        let assert Ok(start) = int.parse(start_str)
        let assert Ok(end) = int.parse(end_str)
        list.range(start, end)
        |> list.fold(0, fn(acc, id) {
          // Needs to be at least 2 digits
          case id >= 10 && has_repeats(int.to_string(id)) {
            True -> acc + id
            False -> acc
          }
        })
      }
      _ -> 0
    }
  }
}

pub fn solve() {
  simplifile.read("./inputs/day02")
  |> result.unwrap("")
  |> string.split(",")
  |> list.map(string.trim)
  |> list.filter(fn(s) { s != "" })
  |> list.fold(0, fn(acc, range) { acc + process_range(range) })
  |> fn(res) { io.println("part 1: " <> int.to_string(res)) }

  simplifile.read("./inputs/day02")
  |> result.unwrap("")
  |> string.split(",")
  |> list.map(string.trim)
  |> list.filter(fn(s) { s != "" })
  |> list.fold(0, fn(acc, range) { acc + part_2(range) })
  |> int.to_string
  |> fn(res) { io.println("part 2: " <> res) }
}

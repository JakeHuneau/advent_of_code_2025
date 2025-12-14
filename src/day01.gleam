import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile

fn rotate(acc: #(Int, Int, Int), movement: String) -> #(Int, Int, Int) {
  let #(position, zero_count, saw_zero_count) = acc
  let direction = string.first(movement) |> result.unwrap("")
  let assert Ok(clicks) = int.parse(string.drop_start(movement, 1))

  let new_position = case direction {
    "L" -> position - clicks
    "R" -> position + clicks
    _ -> position
  }

  let new_saw_zero_count =
    saw_zero_count
    + {
      int.divide(new_position, 100) |> result.unwrap(0) |> int.absolute_value()
    }
    // Everytime over 100 or -100
    + case new_position <= 0 && position != 0 {
      True -> 1
      False -> 0
    }
  // If we cross over 0 but didn't start on it

  // modulus that works with negative
  let zeroed_position = { new_position % 100 + 100 } % 100

  let new_count = case zeroed_position {
    0 -> zero_count + 1
    _ -> zero_count
  }

  #(zeroed_position, new_count, new_saw_zero_count)
}

pub fn solve() {
  let assert Ok(input) = simplifile.read("./inputs/day01")

  let #(final_position, zero_count, saw_zero_count) =
    input
    |> string.split("\n")
    |> list.filter(fn(line) { line != "" })
    |> list.fold(#(50, 0, 0), rotate)

  io.println("Final position " <> int.to_string(final_position))
  io.println("Part 1: " <> int.to_string(zero_count))
  io.println("Part 2: " <> int.to_string(saw_zero_count))
}

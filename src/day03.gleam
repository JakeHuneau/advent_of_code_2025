import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile

fn find_biggest_num(num_str: String) -> Result(#(String, Int), Nil) {
  "9876543210"
  |> string.to_graphemes()
  |> list.find_map(fn(num) {
    num_str
    |> string.to_graphemes()
    |> list.index_map(fn(char, index) { #(char, index) })
    |> list.find_map(fn(pair) {
      let #(char, index) = pair
      case char == num {
        True -> Ok(#(num, index))
        False -> Error(Nil)
      }
    })
  })
}

fn part_1(line: String) -> Int {
  let assert Ok(#(first_num, first_index)) =
    line
    |> string.drop_end(1)
    |> find_biggest_num()

  let assert Ok(#(second_num, _second_index)) =
    line
    |> string.drop_start(first_index + 1)
    |> find_biggest_num()

  let assert Ok(res) = int.parse(first_num <> second_num)
  res
}

/// Generalized part_1, keep track of the string being built
// and take off from the end as we go

fn part_2(line: String) -> Int {
  let #(result, _final_index) =
    list.range(11, 0)
    |> list.fold(#("", 0), fn(acc, i) {
      let #(current_res, last_index) = acc

      case
        line
        |> string.drop_end(i)
        |> string.drop_start(last_index)
        |> find_biggest_num()
      {
        Ok(#(num, index)) -> {
          let actual_index = last_index + index + 1
          #(current_res <> num, actual_index)
        }
        Error(_) -> acc
      }
    })

  let assert Ok(final_num) = int.parse(result)
  final_num
}

pub fn solve() {
  simplifile.read("./inputs/day03")
  |> result.unwrap("")
  |> string.split("\n")
  |> list.filter(fn(line) { line != "" })
  |> list.map(part_1)
  |> list.fold(0, int.add)
  |> int.to_string()
  |> fn(val) { io.println("Part 1: " <> val) }

  simplifile.read("./inputs/day03")
  |> result.unwrap("")
  |> string.split("\n")
  |> list.filter(fn(line) { line != "" })
  |> list.map(part_2)
  |> list.fold(0, int.add)
  |> int.to_string()
  |> fn(val) { io.println("Part 2: " <> val) }
}

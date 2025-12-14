import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn solve() {
  simplifile.read("./inputs/day03_test")
  |> result.unwrap("")

  io.println("Part 1: ")
  io.println("Part 2: ")
}

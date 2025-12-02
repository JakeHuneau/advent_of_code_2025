import argv
import day01
import gleam/io

pub fn main() {
  // Get day from command line args
  case argv.load().arguments {
    ["1"] -> day01.solve()
    _ -> io.println("Usage: gleam run <day>")
  }
}

import argv
import day01
import day02
import day03
import day04
import day05
import day06
import day07
import day08
import day09
import day10
import day11
import day12
import day13
import day14
import day15
import day16
import day17
import day18
import day19
import day20
import day21
import day22
import day23
import day24
import day25
import day26
import day27
import day28
import day29
import day30

import gleam/io

pub fn main() {
  // Get day from command line args
  case argv.load().arguments {
    ["1"] -> day01.solve()
    ["2"] -> day02.solve()
    ["3"] -> day03.solve()
    ["04"] -> day04.solve()
    ["05"] -> day05.solve()
    ["06"] -> day06.solve()
    ["07"] -> day07.solve()
    ["08"] -> day08.solve()
    ["09"] -> day09.solve()
    ["10"] -> day10.solve()
    ["11"] -> day11.solve()
    ["12"] -> day12.solve()
    ["13"] -> day13.solve()
    ["14"] -> day14.solve()
    ["15"] -> day15.solve()
    ["16"] -> day16.solve()
    ["17"] -> day17.solve()
    ["18"] -> day18.solve()
    ["19"] -> day19.solve()
    ["20"] -> day20.solve()
    ["21"] -> day21.solve()
    ["22"] -> day22.solve()
    ["23"] -> day23.solve()
    ["24"] -> day24.solve()
    ["25"] -> day25.solve()
    ["26"] -> day26.solve()
    ["27"] -> day27.solve()
    ["28"] -> day28.solve()
    ["29"] -> day29.solve()
    ["30"] -> day30.solve()
    _ -> io.println("Usage: gleam run <day>")
  }
}

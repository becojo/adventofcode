i = ARGF.readlines.map(&:to_i)

part1 = i.tally.max_by(3) { _2 }.map(&:first).reduce(:*)
puts part1

part2 = i.tally.min_by(3) { _2 }.map(&:first).reduce(:*)
puts part2

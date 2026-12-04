input = ARGF.read
map = {}
width = 0
height = 0

input.lines.each.with_index do |line, y|
  line.chars.each.with_index do |char, x|
    next if char != '#'
    map[[x, y]] = char
    width = [width, x + 1].max
  end
  height = [height, y + 1].max
end


part1 = 0
map.each do |(x, y), char|
  max_size = [width - x, height - y].min

  (1..max_size).each do |size|
    chars = [
      map[[x + size, y + size]],
      map[[x + size, y]],
      map[[x, y + size]],
    ]

    next if chars.compact.size != chars.size

    part1 += 1
  end
end
puts "part1: #{part1}"


squares = Set.new
map.each do |(x, y), char|
  map.each do |(x2, y2), char2|
    next if x == x2 && y == y2
    dx = x2 - x
    dy = y2 - y

    next unless map[[x + dy, y - dx]] && map[[x2 + dy, y2 - dx]]
    squares << [[x, y], [x2, y2], [x + dy, y - dx], [x2 + dy, y2 - dx]].sort
  end
end
puts "part2: #{squares.size}"


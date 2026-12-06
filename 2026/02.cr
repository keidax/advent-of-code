enum Colors : UInt8
  R = 0
  O
  Y
  G
  B
  V = 5
end

# Static lookup for the distance traveled by one instruction.
# First index is the current waypoint, second is the instruction's color.
LOOKUPS = [
  [6, 1, 2, 3, 4, 5] of UInt8,
  [5, 6, 1, 2, 3, 4] of UInt8,
  [4, 5, 6, 1, 2, 3] of UInt8,
  [3, 4, 5, 6, 1, 2] of UInt8,
  [2, 3, 4, 5, 6, 1] of UInt8,
  [1, 2, 3, 4, 5, 6] of UInt8,
]

CHAR2COL = {
  'r' => :r,
  'o' => :o,
  'y' => :y,
  'g' => :g,
  'b' => :b,
  'v' => :v,
} of Char => Colors

input_path = "02_input.txt"
waypoints = File.read(input_path).strip.chars
program = waypoints.map { |char| CHAR2COL[char] }

distance = LOOKUPS[Colors::R.value][program[0].value].to_u32
program.each_cons_pair do |a, b|
  distance += LOOKUPS[a.value][b.value]
end
puts distance

instruction_counts = program.tally
distance2 = 0
last_color = Colors::R

([:r, :v, :b, :g, :y, :o] of Colors).each do |next_color|
  next if instruction_counts.fetch(next_color, 0).zero?

  distance2 += LOOKUPS[last_color.value][next_color.value]
  distance2 += (instruction_counts[next_color] - 1) * 6
  last_color = next_color
end
puts distance2

input_path = "01_input.txt"

sorted_things = File.read(input_path)
  .lines
  .map(&.to_i)
  .tally
  .to_a
  .sort { |a, b| a[1] <=> b[1] }
puts sorted_things.last(3).product { |(k, v)| k }
puts sorted_things.first(3).product { |(k, v)| k }

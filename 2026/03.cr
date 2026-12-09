input_path = "03_input.txt"
input_lines = File.read(input_path).lines

forest = {} of Int32 => Array(Int32)
forest_size = input_lines.size

input_lines.each_with_index do |line, row|
  line.chars.each_with_index do |char, col|
    if char == '#'
      forest[row] ||= [] of Int32
      forest[row] << col
    end
  end
end

square_count = 0

forest.each do |top, tree_cols|
  tree_cols[0..-2].each_with_index do |left, i|
    tree_cols[(i + 1)..].each do |right|
      size = right - left
      bottom = top + size
      break if bottom >= forest_size

      bottom_row = forest[bottom]?
      next unless bottom_row

      if bottom_row.includes?(left) && bottom_row.includes?(right)
        square_count += 1
      end
    end
  end
end

puts square_count

# For part 2, focus on *only* rotated squares, since we've already counted all
# the grid-aligned ones. Search for squares in the orientation:
# ..1.....
# .....2..
# ........
# .4......
# ....3...
#
# Consider that any tree could be (1), then we search for (2) down and to the
# right of (1). Once we have a set of 2 points, see if we can complete the
# square.

# This could be further optimized if we rely on the assumption that `forest` is
# always iterated from top to bottom

tilted_square_count = 0

forest.each do |point1row, tree_cols|
  tree_cols.each do |point1col|
    search_rows = (point1row + 1)..(point1row + point1col)
    search_cols = (point1col + 1)..forest_size

    forest.each do |point2row, next_cols|
      next unless search_rows.includes?(point2row)
      next_cols.each do |point2col|
        next unless search_cols.includes?(point2col)

        # (point2row, point2row) is a possible rotated square corner, see if we
        # can complete the square
        diff_a = point2row - point1row
        diff_b = point2col - point1col

        point3row = point2row + diff_b
        point3col = point2col - diff_a
        next unless (test_row = forest[point3row]?) && test_row.includes?(point3col)

        point4row = point3row - diff_a
        point4col = point3col - diff_b
        next unless (test_row = forest[point4row]?) && test_row.includes?(point4col)

        orig_row = point4row - diff_b
        orig_col = point4col + diff_a
        unless (orig_row == point1row) && (orig_col == point1col)
          puts "something went wrong"
        end

        tilted_square_count += 1
      end
    end
  end
end

puts square_count + tilted_square_count

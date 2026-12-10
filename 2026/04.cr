input_path = "04_input.txt"
input_lines = File.read(input_path).lines

alias Barcode = Array(Char?)

barcodes : Array(Barcode) = input_lines.map do |line|
  line.chars.map do |char|
    case char
    when 'r', 'o', 'y', 'g', 'b', 'v'
      char
    else
      nil
    end
  end
end

def required_instructions(barcode : Barcode) : Int32
  instructions = [nil] of Char?

  while instructions.size < barcode.size
    matched = true

    barcode.each_with_index do |color, i|
      next if color.nil?

      idx = i % instructions.size

      if instructions[idx].nil?
        instructions[idx] = color
        next
      elsif instructions[idx] == color
        next
      else
        matched = false
        break
      end
    end

    return instructions.size if matched

    instructions.fill(nil)
    instructions << nil
  end

  barcode.size
end

puts barcodes.sum { |bc| required_instructions(bc) }

final_barcode = barcodes.reduce([] of Char?) { |acc, bc| acc.concat(bc) }
puts required_instructions(final_barcode)

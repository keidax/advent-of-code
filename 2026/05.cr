input_path = "05_input.txt"
input = File.read(input_path).strip

def to_button(bracket_input : String) : Proc(Int32, Int32)
  case bracket_input
  when /\[(\d+)\]/
    a = $1.to_i
    ->(num : Int32) { num * 10 + a }
  when /\[\*(\d+)\]/
    a = $1.to_i
    ->(num : Int32) { num * a }
  when /\[\/(\d+)\]/
    a = $1.to_i
    ->(num : Int32) { num // a }
  when /\[(\d+)->(\d+)\]/
    # _a instead of a because it needs to have a distinct type from other
    # local vars
    _a, b = $1, $2
    ->(num : Int32) { num.to_s.gsub(_a, b).to_i }
  when /\[oct\]/
    ->(num : Int32) { num.to_s(base: 8).to_i }
  when /\[bksp\]/
    ->(num : Int32) { num // 10 }
  else
    raise "no match for #{bracket_input}"
  end
end

buttons = input.split(" ").map { |i| to_button(i) }

nums = Set{0}

3.times do
  nums.to_a.each do |num|
    buttons.each do |button|
      nums << button.call(num)
    end
  end
end

puts nums.sum

seen = Set(Int32).new

while nums.present?
  next_num = nums.first
  nums.delete(next_num)

  next if seen.includes?(next_num)
  seen << next_num

  buttons.each do |button|
    if (res = button.call(next_num)) < 10_000
      nums << res
    end
  end
end

puts seen.sum

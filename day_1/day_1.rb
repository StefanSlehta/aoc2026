inventory = File.open('day1.txt').readlines.map(&:to_i)

# Part 1
counts = Hash.new(0)
inventory.each { |id| counts[id] += 1 }
top_3 = counts.values.max(3)

puts counts.map { |k, v| top_3.include?(v) ? k : 1 }.reduce(:*)

# Part 2
bottom_3 = counts.values.min(3)
puts counts.map { |k, v| bottom_3.include?(v) ? k : 1 }.reduce(:*)
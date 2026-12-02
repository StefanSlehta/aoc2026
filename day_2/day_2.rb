WAYPOINTS = 'roygbv'.freeze
waypoint_size = WAYPOINTS.size
program = File.open('day_2.txt').read.strip

# PART 2
SORT_ORDER = "#{WAYPOINTS[0]}#{WAYPOINTS.reverse[0..-2]}"
program = program.split('').sort! { |a, b| SORT_ORDER.index(a) <=> SORT_ORDER.index(b) }.join('')

# PART 1
pointer = 0
distance = 0
program.each_char do |c|
    index = WAYPOINTS.index(c)

    if pointer >= index
        distance += waypoint_size - (pointer - index)
        pointer += waypoint_size - (pointer - index)
    elsif pointer < index
        distance += index - pointer
        pointer += index - pointer
    end

    pointer %= 6
end

puts distance
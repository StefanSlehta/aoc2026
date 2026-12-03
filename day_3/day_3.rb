def self.has_trees?(forest, square)
    not [
        forest[square.top_l.i][square.top_l.j],
        forest[square.top_r.i][square.top_r.j],
        forest[square.bottom_l.i][square.bottom_l.j],
        forest[square.bottom_r.i][square.bottom_r.j]
    ].include?('.')
end

Point = Struct.new(:i, :j)
Square = Struct.new(:top_l, :top_r, :bottom_l, :bottom_r)

forest = []
file = File.open("day_3.txt").readlines
file.each { |line| forest << line.strip.split('') }

max_w = forest.size
max_l = forest[0].size
total = 0
(max_w - 1).downto(1).each do |c|
    (0..(max_w - 1 - c)).each do |i|
        (0..(max_l - 1 - c)).each do |j|

            # Part 2 - rotations
            (0..c - 1).each do |r|
                next if (j + r >= max_w || i + r >= max_w || c + i - r < 0 || c + j - r < 0)
                
                square = Square.new(
                    Point.new(i, j + r),
                    Point.new(i + r, c + j),
                    Point.new(c + i - r, j),
                    Point.new(c + i, c + j - r)
                )

                total += 1 if has_trees?(forest, square)
            end
        end
    end
end

puts total
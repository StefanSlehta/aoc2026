class Coordinate
    attr_reader :x, :y

    def initialize(x, y)
        @x, @y = x, y
    end

    def to_s
        "#{x},#{y}"
    end
end

defined, is_from, is_between = *[Hash.new, Hash.new, Hash.new]
input = File.open("day7.txt").readlines

def self.add_without_duplicate_key(hash, key, value)
    while hash.key?(key) do
        key += " "
    end
    hash[key] = value
end

input.each do |line|
    if line.include?("is at")
        match = /([+-]?\d+),([+-]?\d+)/.match(line)
        defined[line.split(" ")[0]] = Coordinate.new(match[1].to_i, match[2].to_i)
    elsif line.include?("from")
        match = /([+-]\d+),([+-]\d+)/.match(line)
        sp = line.split(" ")
        
        key = "#{sp[0]}:#{sp[-1]}"
        inverse_key = "#{sp[-1]}:#{sp[0]}"

        add_without_duplicate_key(is_from, key, Coordinate.new(match[1].to_i, match[2].to_i))
        add_without_duplicate_key(is_from, inverse_key, Coordinate.new(-match[1].to_i, -match[2].to_i))
        
        # is_from["#{sp[0]}:#{sp[-1]}"] = Coordinate.new(match[1].to_i, match[2].to_i)
        # is_from["#{sp[-1]}:#{sp[0]}"] = Coordinate.new(-match[1].to_i, -match[2].to_i)
    else # between
        match = line.split(" ")
        # is_between[key] = "#{match[3]}:#{match[5]}"

        add_without_duplicate_key(is_between, match[0], "#{match[3]}:#{match[5]}")
    end
end
# puts "#{defined.size}, #{is_from.size}, #{is_between.size}"
def self.search(item, is_from, is_between, defined)
    while true do
        puts "#{defined.size}, #{is_from.size}, #{is_between.size}"
        is_from.each do |key, value|
            is, from = key.strip.split(":")
            if defined.key?(from)
                defined_coord = defined[from]
                defined[is] = Coordinate.new(defined_coord.x + value.x, defined_coord.y + value.y)
                
                return defined[is] if is == item
                
                is_from.delete(key)
            elsif defined.key?(is)
                defined_coord = defined[is]
                defined[from] = Coordinate.new(defined_coord.x - value.x, defined_coord.y - value.y)
                
                return defined[from] if from == item
                
                is_from.delete(key)
            end
        end
        
        is_between.each do |key, value|
            between_a, between_b = value.split(":")
            if defined.key?(between_a) && defined.key?(between_b)
                coord_a = defined[between_a]
                coord_b = defined[between_b]
                defined[key.strip] = Coordinate.new((coord_a.x + coord_b.x) / 2, (coord_a.y + coord_b.y) / 2)
                
                return defined[key.strip] if key.strip == item
                
                is_between.delete(key)
            elsif defined.key?(key.strip)
                if defined.key?(between_a) || defined.key?(between_b)
                    defined_key = defined.key?(between_a) ? between_a : between_b
                    unknown = defined.key?(between_a) ? between_b : between_a

                    coord_a = defined[defined_key]
                    coord_b = defined[key.strip]
                    x = if coord_b.x > coord_a.x
                        coord_b.x + (coord_b.x - coord_a.x).abs
                    else
                        coord_b.x - (coord_b.x - coord_a.x).abs
                    end

                    y = if coord_b.y > coord_a.y
                        coord_b.y + (coord_b.y - coord_a.y).abs
                    else
                        coord_b.y - (coord_b.y - coord_a.y).abs
                    end

                    defined[unknown] = Coordinate.new(x, y)

                    is_between.delete(key)

                    return defined[unknown] if unknown == item
                end
            end
        end
    end
end

# puts search("SHOVEL", is_from, is_between, defined)
puts search("X", is_from, is_between, defined)
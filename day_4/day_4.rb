def self.shortest_repeat(str)
    (1..str.size).each do |k|
        h = Hash.new
        good = true
        (0..str.size - 1).each do |i|
            if h[i % k] != str[i]
                if h[i % k].nil? || h[i % k] == '?'
                    h[i % k] = str[i]
                elsif str[i] == '?'
                    next
                else
                    good = false
                    break
                end
            end
        end

        return k if good
    end
end

def self.part_1(inputs)
    puts inputs.map { |input| input.strip.empty? ? 0 : shortest_repeat(input.strip) }.sum
end

def self.part_2(inputs)
    puts shortest_repeat(inputs.gsub(/\n/, '').strip)
end

part_1(File.open("day_4.txt").readlines)
part_2(File.open("day_4.txt").read)
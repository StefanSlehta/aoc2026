require 'set'
input = File.read("day5.txt")
NON_STARTER = %w(* / bksp oct)
COMMANDS = input.split(" ").map { |c| c[1..-2] }
RESULTS = Set.new
SEEN = Set.new

def self.perform(str, cmd)
  num = /^\d+$/.match(cmd)
  return str == '0' ? str.gsub('0', num[0]) : str + num[0].to_s if num

  mul = /^\*(\d+)$/.match(cmd)
  return (str.to_i * mul[1].to_i).to_s if mul

  div = /^\/(\d+)$/.match(cmd)
  return (str.to_i / div[1].to_i).to_s if div

  bks = /^bksp$/.match(cmd)
  return str[0..-2] if bks

  oct = /^oct$/.match(cmd)
  return str.to_i.to_s(8) if oct

  swp = /^(\d+)->(\d+)$/.match(cmd)
  return str.to_s.gsub(swp[1], swp[2])
end

def self.find_part1(running_commands, sum)
  return if running_commands.size >= 3

  COMMANDS.each do |cmd|
    next if sum.to_s == '0' && NON_STARTER.any? { |ns| cmd.start_with?(ns) }
    next if running_commands.size == 3
    
    running_commands = Array.new(running_commands + [cmd])
    
    if SEEN.include?(running_commands)
      running_commands.pop
      next
    end

    result = perform(sum, cmd)
    RESULTS << result
    SEEN << running_commands
    
    find_part1(running_commands, result)
    running_commands.pop
  end
end

def self.find_part2(running_commands, sum)  
  COMMANDS.each do |cmd|
    next if sum.to_s == '0' && NON_STARTER.any? { |ns| cmd.start_with?(ns) }

    running_commands = Array.new(running_commands + [cmd])
    result = perform(sum, cmd)
    next if RESULTS.include?(result)

    if result.to_s.size < 5
      RESULTS << result
      find_part2(running_commands, result)
    end
    
    running_commands.pop
  end
end

# find_part1([], '0')
find_part2([], '0')
puts RESULTS.to_a.map(&:to_i).uniq.sum
filepath = ARGV[0] || 'input.txt'

puts "reading from #{filepath}"

count_by_id = Hash.new

File.foreach(filepath).each do |row|
  id = row.strip
  count_by_id[id] = (count_by_id[id] || 0) + 1
end

puts count_by_id.to_a
  .sort { |a, b| a[1] <=> b[1] }
  .reverse
  .first(3)
  .map { |pair| pair[0].to_i }
  .reduce(:*)

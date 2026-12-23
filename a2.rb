A BIT

n = 0
until n >= 10
  n += 1
  next if n.even?
  break if n > 7
  puts n
end
puts "stopped at #{n}"


1
3
5
7
stopped at 9 
 next ignores even no.s and after 9>7 condition is true and it breaks


B BIT 

def grade(score)
  case score
  when (90..)    then "A"
  when 75...90   then "B"
  when Integer   then "C"
  when nil       then "absent"
  else "invalid"
  end
end

puts grade(90)
puts grade(89.5)
puts grade(40)
puts grade(40.5)
puts grade(nil)

A -fits fist when
B - falls under 75 to 90
C - misses first two whens and the next when also as its float so invalid
invalid
absent



C BIT

total = 0
[1, 2, 3].each do |num|
  total += num
  last = num
end

for i in 1..3
  seen = i * 10
end

puts total
puts defined?(last).inspect
puts seen
puts i

6
3
30
3


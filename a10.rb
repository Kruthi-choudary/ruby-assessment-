def route(input)
  case input
  in ["add", Integer => a, Integer => b] then "sum #{a + b}"
  in ["echo", first, *rest] then "#{first} and #{rest.size} more"
  in { user: String => name, age: Integer => age } if age >= 18 then "#{name} may enter"
  in { user: } then "#{user} is blocked"
  end
end

puts route(["add", 2, 3])
puts route(["echo", "hi", "there", "you"])
puts route({ user: "Asha", age: 30, city: "Pune" })
puts route({ user: "Ravi", age: 12 })
begin
  route(["add", 2, "3"])
rescue NoMatchingPatternError
  puts "no match"
end



sum 5
hi and 2 more
ahsha may enter
ravi is blocked
no match


Point = Data.define(:x, :y) do
  def +(other) = with(x: x + other.x, y: y + other.y)
end

a = Point.new(x: 1, y: 2)
b = a + Point.new(3, 4)
puts a.x
puts b.x * b.y
puts a == Point.new(1, 2)
puts a.respond_to?(:x=)

letters = %w[a b].each
puts letters.next
puts letters.peek
puts letters.next
begin
  letters.next
rescue StopIteration
  puts "finished"
end

1
24
true
false
a
b
b
finished

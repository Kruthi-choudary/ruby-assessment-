puts "42abc".to_i
=42 coz .to_i converts it to int 
puts "abc".to_i
=0 coz letters are ignored and any other value which isnt numeric is converted to 0
begin
  puts Integer("42abc")
rescue ArgumentError
  puts "not a number"
end=not a no. because integer() expects a string which it is tryi
ng to cnvert to int so wrong argument is passed
puts(-3.7.truncate)=-3 it tries to truncate ie remve demcial portion
puts(-3.7.floor)=4 it tries to round to nearest lesser int
puts "5" * 3
=555 as its repeating a string
puts [5, 6] * "-"
=5-6

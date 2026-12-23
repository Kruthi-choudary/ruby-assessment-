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

B BIT

config = { env: "dev", tags: ["a"] }.freeze
copy = config.dup
copy[:env] = "test"
copy[:tags] << "b"
puts config[:env]
puts config[:tags].inspect
puts config.frozen?
puts copy.frozen?


puts config[:env]= dev cz its forzen up
puts config[:tags].inspect =[a] coz its frozen
puts config.frozen? =true its forzen
puts copy.frozen?= false its not frozen as we didnt say it expicilty


C BIT

values = [nil, false, 0, ""]
puts values.compact.inspect
puts values.select(&:itself).inspect

port = 0 || 8080
puts port
name = ""
puts name ? "has name" : "no name"
puts nil.to_a.inspect


puts values.compact.inspect =[false,0,""] as compact removes nil
puts values.select(&:itself).inspect =[0] as select picks up only truth values ie false and nil are ignored
puts port ignores 8080 coz if first statement is true next is ignored
puts name ? "has name" : "no name" =has name 
puts nil.to_a.inspect= nill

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
